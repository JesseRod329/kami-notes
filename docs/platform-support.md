# Platform Support Matrix

## Runtime support

- **macOS 14-25**: Supported with fallback translucent glass materials.
- **macOS 26+ (Tahoe)**: Supported with native Liquid Glass APIs.

## Tahoe enhancements used

- SwiftUI `glassEffect(_:in:)`
- SwiftUI `backgroundExtensionEffect()`
- AppKit `NSGlassEffectView`
- AppKit `NSGlassEffectContainerView`

All Tahoe-specific code paths are availability-gated.
