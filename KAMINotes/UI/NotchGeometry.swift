import AppKit

enum NotchGeometry {
    static let hitWidth: CGFloat = 248
    static let hitHeight: CGFloat = 30
    static let panelSize = CGSize(width: 460, height: 430)
    static let panelCornerRadius: CGFloat = 24
    static let collapsedWidth: CGFloat = 236
    static let collapsedHeight: CGFloat = 38

    static func notchFrame(on screen: NSScreen) -> NSRect {
        let originX = screen.frame.midX - (hitWidth / 2)
        let originY = screen.frame.maxY - hitHeight
        return NSRect(x: originX, y: originY, width: hitWidth, height: hitHeight)
    }

    static func collapsedFrame(on screen: NSScreen) -> NSRect {
        let originX = screen.frame.midX - (collapsedWidth / 2)
        let originY = screen.frame.maxY - collapsedHeight
        return NSRect(x: originX, y: originY, width: collapsedWidth, height: collapsedHeight)
    }

    static func expandedFrame(on screen: NSScreen) -> NSRect {
        let width = min(panelSize.width, screen.frame.width * 0.96)
        let height = min(panelSize.height, screen.frame.height * 0.90)
        let originX = screen.frame.midX - (width / 2)
        let originY = screen.frame.maxY - height
        return NSRect(x: originX, y: originY, width: width, height: height)
    }
}
