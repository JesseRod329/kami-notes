import XCTest
@testable import KAMINotes

final class GlassCapabilityResolverTests: XCTestCase {
    func test_returns_tahoeNative_when_injected_true() {
        let resolver = GlassCapabilityResolver(tahoeCheck: { true })
        XCTAssertEqual(resolver.capability(), .tahoeNative)
    }

    func test_returns_legacyFallback_when_injected_false() {
        let resolver = GlassCapabilityResolver(tahoeCheck: { false })
        XCTAssertEqual(resolver.capability(), .legacyFallback)
    }
}
