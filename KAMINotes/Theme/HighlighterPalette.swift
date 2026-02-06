import AppKit
import SwiftUI

extension HighlighterPreset {
    var displayName: String {
        rawValue.capitalized
    }

    var editorHighlightColor: Color {
        switch self {
        case .yellow: return Color(red: 1.00, green: 0.96, blue: 0.55)
        case .pink: return Color(red: 0.99, green: 0.76, blue: 0.88)
        case .orange: return Color(red: 1.00, green: 0.85, blue: 0.58)
        case .mint: return Color(red: 0.75, green: 0.96, blue: 0.84)
        case .blue: return Color(red: 0.75, green: 0.88, blue: 1.00)
        case .purple: return Color(red: 0.86, green: 0.78, blue: 0.99)
        }
    }

    var nsEditorHighlightColor: NSColor {
        switch self {
        case .yellow: return NSColor(calibratedRed: 1.00, green: 0.96, blue: 0.55, alpha: 0.55)
        case .pink: return NSColor(calibratedRed: 0.99, green: 0.76, blue: 0.88, alpha: 0.55)
        case .orange: return NSColor(calibratedRed: 1.00, green: 0.85, blue: 0.58, alpha: 0.55)
        case .mint: return NSColor(calibratedRed: 0.75, green: 0.96, blue: 0.84, alpha: 0.50)
        case .blue: return NSColor(calibratedRed: 0.75, green: 0.88, blue: 1.00, alpha: 0.52)
        case .purple: return NSColor(calibratedRed: 0.86, green: 0.78, blue: 0.99, alpha: 0.54)
        }
    }

    @available(macOS 15.0, *)
    var textHighlightColorScheme: NSAttributedString.TextHighlightColorScheme {
        switch self {
        case .yellow: return .default
        case .pink: return .pink
        case .orange: return .orange
        case .mint: return .mint
        case .blue: return .blue
        case .purple: return .purple
        }
    }
}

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
        case .yellow: return NSColor(calibratedRed: 1.00, green: 0.92, blue: 0.35, alpha: 1.00)
        case .pink: return NSColor(calibratedRed: 0.94, green: 0.56, blue: 0.74, alpha: 1.00)
        case .green: return NSColor(calibratedRed: 0.33, green: 0.80, blue: 0.42, alpha: 1.00)
        case .blue: return NSColor(calibratedRed: 0.28, green: 0.61, blue: 0.98, alpha: 1.00)
        case .orange: return NSColor(calibratedRed: 0.96, green: 0.57, blue: 0.24, alpha: 1.00)
        }
    }
}
