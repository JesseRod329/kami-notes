# Glass + Highlighter Research Notes

Date: 2026-02-06

## Goal
Ship a Tahoe-first Liquid Glass implementation with adjustable "Liquid Amount" and highlighter-style typing while keeping macOS 14-25 behavior stable and readable.

## API Findings

### Liquid Glass capabilities
- `glassEffect(_ glass: in:)` is available on macOS 26+.
- `backgroundExtensionEffect()` is available on macOS 26+.
- AppKit provides `NSGlassEffectView` and `NSGlassEffectContainerView` on macOS 26+.
- There is no direct "intensity" scalar API for glass.

Implementation consequence:
- "Liquid Amount" must map to a recipe of style and visual coefficients:
  - Tahoe style (`.clear` vs `.regular`)
  - SwiftUI tint opacity
  - AppKit tint alpha
  - Border and shadow strength
  - Fallback material overlay alpha

### Highlighter typing capabilities
- `NSTextHighlightStyleAttributeName` and `NSTextHighlightColorSchemeAttributeName` exist, but modern highlight schemes are documented for newer text systems and OS versions.
- macOS 14 baseline requires a compatibility path.

Implementation consequence:
- Use `NSTextView` with deterministic typing attributes.
- On macOS 15+, also apply text highlight style/color-scheme attributes where available.
- On macOS 14 fallback, rely on background-color typing attributes.

## Chosen Visual Ranges

### Tahoe (macOS 26+)
- Style threshold: `amount < 0.35 => .clear`, otherwise `.regular`.
- SwiftUI glass tint opacity: `0.18 ... 0.76`.
- AppKit glass tint alpha: `0.12 ... 0.68`.
- Border opacity: `0.18 ... 0.48`.
- Shadow opacity: `0.08 ... 0.26`.

### Legacy fallback (macOS 14-25)
- Material base: `ultraThinMaterial`.
- Tint overlay opacity: `0.10 ... 0.40`.
- Border opacity: `0.24 ... 0.44`.
- Shadow opacity: `0.14 ... 0.34`.

These ranges preserve readability and avoid over-darkening the editor content at high glass amounts.

## Performance Notes
- Keep fallback effects to one material layer + one tint overlay to avoid excess compositing cost.
- Use one glass background container in panel rendering.
- Avoid per-keystroke expensive layout churn: typing styling updates only touch text attributes.

## Shipping Truth
- macOS 26+: native Liquid Glass path with full slider effect.
- macOS 14-25: honest fallback that keeps control semantics but not identical Tahoe fidelity.
- Highlighter is editor-only presentation behavior; markdown text remains canonical persisted content.
