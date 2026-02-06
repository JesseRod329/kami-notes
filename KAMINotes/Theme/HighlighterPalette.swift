import AppKit
import SwiftUI

extension NoteAccent {
    var stickyBackground: Color {
        switch self {
        case .yellow: return Color(red: 0.99, green: 0.94, blue: 0.52)
        case .pink: return Color(red: 0.99, green: 0.83, blue: 0.89)
        case .green: return Color(red: 0.82, green: 0.96, blue: 0.74)
        case .blue: return Color(red: 0.80, green: 0.91, blue: 0.99)
        case .orange: return Color(red: 1.00, green: 0.87, blue: 0.65)
        }
    }

    var stickyForeground: Color {
        Color.black.opacity(0.85)
    }

    var glassTint: Color {
        switch self {
        case .yellow: return Color(red: 1.00, green: 0.92, blue: 0.35)
        case .pink: return Color(red: 0.94, green: 0.56, blue: 0.74)
        case .green: return Color(red: 0.33, green: 0.80, blue: 0.42)
        case .blue: return Color(red: 0.28, green: 0.61, blue: 0.98)
        case .orange: return Color(red: 0.96, green: 0.57, blue: 0.24)
        }
    }

    var nsGlassTint: NSColor {
        switch self {
        case .yellow: return NSColor(calibratedRed: 1.00, green: 0.92, blue: 0.35, alpha: 0.42)
        case .pink: return NSColor(calibratedRed: 0.94, green: 0.56, blue: 0.74, alpha: 0.40)
        case .green: return NSColor(calibratedRed: 0.33, green: 0.80, blue: 0.42, alpha: 0.38)
        case .blue: return NSColor(calibratedRed: 0.28, green: 0.61, blue: 0.98, alpha: 0.40)
        case .orange: return NSColor(calibratedRed: 0.96, green: 0.57, blue: 0.24, alpha: 0.40)
        }
    }
}
