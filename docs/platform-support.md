# Platform Support Matrix

## Runtime support

- **macOS 14-25**: Supported with fallback translucent materials and mapped liquid controls.
- **macOS 26+ (Tahoe)**: Supported with native Liquid Glass APIs and full liquid mapping.

## Tahoe enhancements used

- SwiftUI `glassEffect(_:in:)`
- SwiftUI `backgroundExtensionEffect()`
- AppKit `NSGlassEffectView`
- AppKit `NSGlassEffectContainerView`

All Tahoe-specific code paths are availability-gated.

## Capability Truth Table

| Feature | macOS 26+ | macOS 14-25 |
|---|---|---|
| Liquid Amount slider | Native glass style/tint mapping | Fallback material/tint mapping |
| Highlighter typing preset | Editor-only preset; modern highlight attributes when available | Editor-only preset using fallback attributes |
| Preview mode highlighting | Not applied | Not applied |

This app does not claim visual parity between Tahoe Liquid Glass and legacy fallback rendering.
