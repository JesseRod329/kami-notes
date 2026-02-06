# KAMI NOTES

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![CI](https://img.shields.io/github/actions/workflow/status/JesseRod329/kami-notes/ci.yml?branch=main&label=CI)
![macOS](https://img.shields.io/badge/macOS-14%2B-111111)
![Tahoe](https://img.shields.io/badge/Enhanced%20for-macOS%2026%20Tahoe-007AFF)
![Swift](https://img.shields.io/badge/Swift-6-orange)
![Xcode](https://img.shields.io/badge/Xcode-26.3-blue)

KAMI NOTES is a notch-anchored macOS sticky note app for one quick temporary thought, with a Markdown editor and two visual modes:

- `Classic Sticky`: yellow (or accent color) note aesthetic.
- `Go Glass`: Liquid Glass on macOS 26+ with graceful fallback on macOS 14-25.

![KAMI Logo](docs/assets/kami-logo.png)

## Features

- Menubar-only app shell (`LSUIElement`) with no dock icon.
- Notch hover, click, and global hotkey toggle.
- Springboard expansion from notch hit region.
- One persistent note saved at `~/Library/Application Support/KAMINotes/note.json`.
- Markdown edit/preview toggle.
- Highlighter typing preset in editor mode.
- Continuous `Liquid Amount` slider in glass mode.
- Smart hybrid auto-close policy.

## Platform Support

- Baseline support: macOS 14+
- Enhanced visuals: macOS 26 Tahoe+
- Details: [docs/platform-support.md](docs/platform-support.md)

## Shipped Behavior Matrix

| Capability | macOS 26+ (Tahoe) | macOS 14-25 |
|---|---|---|
| Liquid Glass surface | Native `glassEffect` + `NSGlassEffectView` | Fallback material + tint overlay |
| Liquid Amount slider | Full visual mapping to Tahoe glass recipe | Full control semantics with fallback recipe |
| Highlighter typing preset | Editor typing preset with modern highlight attributes where available | Editor typing preset via fallback typing attributes |
| Markdown preview tinting | Not tinted (editor-only highlighting) | Not tinted (editor-only highlighting) |

## Run Locally (Xcode)

1. Clone this repository.
2. Generate the Xcode project:
   ```bash
   xcodegen generate
   ```
3. Open and run:
   ```bash
   open KAMINotes.xcodeproj
   ```
4. Press `Cmd+R` in Xcode.

## CLI Build/Test

```bash
xcodegen generate
xcodebuild -project KAMINotes.xcodeproj -scheme KAMINotes -destination 'platform=macOS' test
```

## Packaging

This v1 channel is source-first and does **not** provide notarized/stapled DMG downloads.

- Local packaging steps: [docs/packaging-local.md](docs/packaging-local.md)
- Notarization roadmap: [docs/notarization-roadmap.md](docs/notarization-roadmap.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## Security

See [SECURITY.md](SECURITY.md).

## License

MIT. See [LICENSE](LICENSE).
