# Notarization Roadmap

Public notarized DMG release is intentionally deferred in v1.

## Planned Phase

1. Configure Developer ID certificate and keychain import in CI.
2. Sign app with hardened runtime.
3. Submit DMG via `xcrun notarytool submit --wait`.
4. Staple with `xcrun stapler staple`.
5. Verify with `spctl` and `stapler validate`.

## Current Policy

- No notarized/stapled binaries are promised in this channel.
- Source + Xcode local builds are the supported install path.
