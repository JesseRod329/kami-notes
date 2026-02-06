import SwiftUI

struct GlassStyleRenderer {
    let capability: GlassCapability
    let accent: NoteAccent

    var baseTint: Color {
        switch capability {
        case .tahoeNative:
            accent.glassTint.opacity(0.14)
        case .legacyFallback:
            accent.glassTint.opacity(0.20)
        }
    }

    var borderTint: Color {
        accent.glassTint.opacity(capability == .tahoeNative ? 0.45 : 0.35)
    }

    var shadowOpacity: Double {
        capability == .tahoeNative ? 0.16 : 0.24
    }
}
