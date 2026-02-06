import AppKit
import KeyboardShortcuts
import SwiftUI

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    let panelState = PanelState()
    let noteStore = NoteStore()

    private let preferences = AppPreferences()
    private let hotkeyManager = HotkeyManager()
    private let hotkeySetupWindow = HotkeySetupWindowController()

    private var panelController: PanelWindowController?
    private var notchHitController: NotchHitWindowController?
    private var statusItem: NSStatusItem?
    private var uiTestWindow: NSWindow?

    private var hoverExpandTask: DispatchWorkItem?
    private var closeObserver: NSObjectProtocol?
    private var screenObserver: NSObjectProtocol?

    func applicationDidFinishLaunching(_ notification: Notification) {
        let launchArguments = ProcessInfo.processInfo.arguments
        let isUITesting = launchArguments.contains("--ui-testing")
        let shouldOpenUITestPanel = launchArguments.contains("--ui-testing-open-panel")

        NSApplication.shared.setActivationPolicy(isUITesting ? .regular : .accessory)

        panelState.noteIsEmptyProvider = { [weak self] in
            self?.noteStore.isMarkdownEmpty ?? false
        }
        panelState.autoCollapseHandler = { [weak self] in
            self?.collapsePanel()
        }

        if isUITesting {
            configureUITestWindow(openPanel: shouldOpenUITestPanel)
            return
        }

        panelController = PanelWindowController(
            rootView: AnyView(NotePanelView(onRequestClose: { [weak self] in
                self?.collapsePanel()
            })),
            panelState: panelState,
            noteStore: noteStore
        )

        notchHitController = NotchHitWindowController(
            onTap: { [weak self] in
                self?.togglePanel()
            },
            onHoverChanged: { [weak self] hovering in
                self?.handleNotchHover(hovering)
            }
        )
        notchHitController?.show(on: NSScreen.main)

        hotkeyManager.registerToggle(action: { [weak self] in
            self?.togglePanel()
        })

        configureStatusItem()
        configureObservers()
        presentHotkeySetupIfNeeded()
    }

    func applicationWillTerminate(_ notification: Notification) {
        if let closeObserver {
            NotificationCenter.default.removeObserver(closeObserver)
        }
        if let screenObserver {
            NotificationCenter.default.removeObserver(screenObserver)
        }
    }

    private func configureStatusItem() {
        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        item.button?.title = "🗒"
        item.button?.action = #selector(togglePanelAction)
        item.button?.target = self
        statusItem = item
    }

    private func configureObservers() {
        screenObserver = NotificationCenter.default.addObserver(
            forName: NSApplication.didChangeScreenParametersNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.notchHitController?.updateFrame(on: NSScreen.main)
                self.panelController?.reposition(on: NSScreen.main)
            }
        }

        closeObserver = NotificationCenter.default.addObserver(
            forName: NSWindow.willCloseNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.panelState.requestCollapse()
            }
        }
    }

    private func presentHotkeySetupIfNeeded() {
        if KeyboardShortcuts.getShortcut(for: HotkeyName.globalToggle) == nil,
           !preferences.didShowHotkeySetup {
            hotkeySetupWindow.show { [weak self] in
                self?.preferences.didShowHotkeySetup = true
            }
        }
    }

    @objc private func togglePanelAction() {
        togglePanel()
    }

    private func togglePanel() {
        panelState.isExpanded ? collapsePanel() : expandPanel()
    }

    private func handleNotchHover(_ hovering: Bool) {
        panelState.setPointerInside(hovering)

        hoverExpandTask?.cancel()
        hoverExpandTask = nil

        guard hovering, !panelState.isExpanded else {
            panelState.scheduleSmartCollapseIfNeeded()
            return
        }

        let task = DispatchWorkItem { [weak self] in
            guard let self else { return }
            if self.panelState.isPointerInside, !self.panelState.isExpanded {
                self.expandPanel()
            }
        }
        hoverExpandTask = task
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: task)
    }

    private func expandPanel() {
        guard !panelState.isExpanded else { return }

        panelState.requestExpand()
        let screen = statusItem?.button?.window?.screen ?? NSScreen.main
        let notchFrame = notchHitController?.currentFrame
            ?? (screen.map { NotchGeometry.notchFrame(on: $0) } ?? .zero)
        panelController?.expand(from: notchFrame, on: screen)
    }

    private func collapsePanel() {
        guard panelState.isExpanded else { return }

        panelState.requestCollapse()
        let screen = statusItem?.button?.window?.screen ?? NSScreen.main
        let notchFrame = notchHitController?.currentFrame
            ?? (screen.map { NotchGeometry.notchFrame(on: $0) } ?? .zero)
        panelController?.collapse(to: notchFrame, on: screen)
    }

    private func configureUITestWindow(openPanel: Bool) {
        let root = NotePanelView(onRequestClose: { [weak self] in
            self?.panelState.requestCollapse()
            self?.uiTestWindow?.orderOut(nil)
        })
            .environmentObject(panelState)
            .environmentObject(noteStore)

        let hostView = NSHostingView(rootView: root)
        let window = NSWindow(
            contentRect: NSRect(origin: .zero, size: NotchGeometry.panelSize),
            styleMask: [.titled, .closable, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        window.title = "KAMI NOTES UI Test"
        window.isReleasedWhenClosed = false
        window.center()
        window.contentView = hostView
        uiTestWindow = window

        guard openPanel else {
            window.orderOut(nil)
            return
        }

        panelState.requestExpand()
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
