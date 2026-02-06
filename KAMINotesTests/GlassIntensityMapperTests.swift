import XCTest
@testable import KAMINotes

final class GlassIntensityMapperTests: XCTestCase {
    func test_recipe_clamps_amount_bounds() {
        let low = GlassIntensityMapper.recipe(for: .legacyFallback, amount: -1)
        let high = GlassIntensityMapper.recipe(for: .legacyFallback, amount: 2)

        XCTAssertEqual(low.amount, 0, accuracy: 0.0001)
        XCTAssertEqual(high.amount, 1, accuracy: 0.0001)
    }

    func test_tahoe_native_recipe_switches_style_based_on_amount() {
        let low = GlassIntensityMapper.recipe(for: .tahoeNative, amount: 0.1)
        let mid = GlassIntensityMapper.recipe(for: .tahoeNative, amount: 0.5)
        let high = GlassIntensityMapper.recipe(for: .tahoeNative, amount: 1.0)

        XCTAssertEqual(low.tahoeStyle, .clear)
        XCTAssertEqual(mid.tahoeStyle, .regular)
        XCTAssertEqual(high.tahoeStyle, .regular)
        XCTAssertTrue(high.tahoeTintOpacity > mid.tahoeTintOpacity)
    }

    func test_legacy_fallback_recipe_remains_regular_and_monotonic() {
        let low = GlassIntensityMapper.recipe(for: .legacyFallback, amount: 0.0)
        let mid = GlassIntensityMapper.recipe(for: .legacyFallback, amount: 0.5)
        let high = GlassIntensityMapper.recipe(for: .legacyFallback, amount: 1.0)

        XCTAssertEqual(low.tahoeStyle, .regular)
        XCTAssertEqual(mid.tahoeStyle, .regular)
        XCTAssertEqual(high.tahoeStyle, .regular)
        XCTAssertTrue(mid.fallbackTintOpacity > low.fallbackTintOpacity)
        XCTAssertTrue(high.fallbackTintOpacity > mid.fallbackTintOpacity)
    }
}
