import Foundation

enum TahoeGlassStyle: Equatable {
    case clear
    case regular
}

struct GlassIntensityRecipe: Equatable {
    let amount: Double
    let tahoeStyle: TahoeGlassStyle
    let tahoeTintOpacity: Double
    let appKitTintAlpha: Double
    let fallbackTintOpacity: Double
    let borderOpacity: Double
    let shadowOpacity: Double
}

struct GlassIntensityMapper {
    static func recipe(for capability: GlassCapability, amount: Double) -> GlassIntensityRecipe {
        let amount = min(max(amount, 0), 1)

        switch capability {
        case .tahoeNative:
            let tahoeStyle: TahoeGlassStyle = amount < 0.35 ? .clear : .regular
            return GlassIntensityRecipe(
                amount: amount,
                tahoeStyle: tahoeStyle,
                tahoeTintOpacity: 0.18 + (0.58 * amount),
                appKitTintAlpha: 0.12 + (0.56 * amount),
                fallbackTintOpacity: 0.08 + (0.20 * amount),
                borderOpacity: 0.18 + (0.30 * amount),
                shadowOpacity: 0.08 + (0.18 * amount)
            )
        case .legacyFallback:
            return GlassIntensityRecipe(
                amount: amount,
                tahoeStyle: .regular,
                tahoeTintOpacity: 0.20 + (0.42 * amount),
                appKitTintAlpha: 0.16 + (0.44 * amount),
                fallbackTintOpacity: 0.10 + (0.30 * amount),
                borderOpacity: 0.24 + (0.20 * amount),
                shadowOpacity: 0.14 + (0.20 * amount)
            )
        }
    }
}
