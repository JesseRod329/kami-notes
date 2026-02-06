import AppKit

@MainActor
final class NotchHitWindowController {
    private let window: NSWindow
    private let hitView: NotchHitView
    private var screenObservation: NSObjectProtocol?

    init(onTap: @escaping () -> Void, onHoverChanged: @escaping (Bool) -> Void) {
        hitView = NotchHitView(onTap: onTap, onHoverChanged: onHoverChanged)

        window = NSWindow(
            contentRect: .zero,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.level = .statusBar
        window.ignoresMouseEvents = false
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        window.contentView = hitView

        screenObservation = NotificationCenter.default.addObserver(
            forName: NSApplication.didChangeScreenParametersNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.updateFrame(on: NSScreen.main)
            }
        }
    }

    var currentFrame: NSRect {
        window.frame
    }

    func show(on screen: NSScreen?) {
        updateFrame(on: screen)
        window.orderFrontRegardless()
    }

    func hide() {
        window.orderOut(nil)
    }

    func updateFrame(on screen: NSScreen?) {
        guard let screen = screen ?? NSScreen.main else { return }
        window.setFrame(NotchGeometry.notchFrame(on: screen), display: true)
    }
}

private final class NotchHitView: NSView {
    private let onTap: () -> Void
    private let onHoverChanged: (Bool) -> Void
    private var trackingArea: NSTrackingArea?

    init(onTap: @escaping () -> Void, onHoverChanged: @escaping (Bool) -> Void) {
        self.onTap = onTap
        self.onHoverChanged = onHoverChanged
        super.init(frame: .zero)
        wantsLayer = true
        layer?.backgroundColor = NSColor.clear.cgColor
    }

    required init?(coder: NSCoder) {
        nil
    }

    override func updateTrackingAreas() {
        super.updateTrackingAreas()

        if let trackingArea {
            removeTrackingArea(trackingArea)
        }

        let options: NSTrackingArea.Options = [.activeAlways, .mouseEnteredAndExited, .inVisibleRect]
        let trackingArea = NSTrackingArea(rect: bounds, options: options, owner: self, userInfo: nil)
        addTrackingArea(trackingArea)
        self.trackingArea = trackingArea
    }

    override func mouseEntered(with event: NSEvent) {
        onHoverChanged(true)
    }

    override func mouseExited(with event: NSEvent) {
        onHoverChanged(false)
    }

    override func mouseDown(with event: NSEvent) {
        onTap()
    }

    override func hitTest(_ point: NSPoint) -> NSView? {
        self
    }
}
