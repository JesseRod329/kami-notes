import AppKit
import SwiftUI

@MainActor
final class HotkeySetupWindowController {
    private var window: NSWindow?

    func show(onComplete: @escaping () -> Void) {
        let view = HotkeySetupView(onComplete: { [weak self] in
            onComplete()
            self?.close()
        })

        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 440, height: 210),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        window.center()
        window.title = "KAMI NOTES Setup"
        window.isReleasedWhenClosed = false
        window.contentView = NSHostingView(rootView: view)

        self.window = window
        NSApp.activate(ignoringOtherApps: true)
        window.makeKeyAndOrderFront(nil)
    }

    func close() {
        window?.orderOut(nil)
        window = nil
    }
}
