import SwiftUI

struct GlassStyleRenderer {
    let accent: NoteAccent
    let recipe: GlassIntensityRecipe

    var baseTint: Color {
        accent.glassTint.opacity(recipe.fallbackTintOpacity)
    }

    var borderTint: Color {
        accent.glassTint.opacity(recipe.borderOpacity)
    }

    var shadowOpacity: Double {
        recipe.shadowOpacity
    }

    var tahoeTint: Color {
        accent.glassTint.opacity(recipe.tahoeTintOpacity)
    }
}
