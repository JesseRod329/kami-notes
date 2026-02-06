import Foundation

enum GlassCapability: Equatable {
    case tahoeNative
    case legacyFallback
}

struct GlassCapabilityResolver {
    private let tahoeCheck: () -> Bool

    init(tahoeCheck: @escaping () -> Bool = {
        if #available(macOS 26.0, *) {
            return true
        }
        return false
    }) {
        self.tahoeCheck = tahoeCheck
    }

    func capability() -> GlassCapability {
        tahoeCheck() ? .tahoeNative : .legacyFallback
    }
}
