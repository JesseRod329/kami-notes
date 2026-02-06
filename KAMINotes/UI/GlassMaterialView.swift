import AppKit
import SwiftUI

struct GlassMaterialView: View {
    let accent: NoteAccent
    let cornerRadius: CGFloat
    let capabilityResolver: GlassCapabilityResolver

    init(
        accent: NoteAccent,
        cornerRadius: CGFloat = NotchGeometry.panelCornerRadius,
        capabilityResolver: GlassCapabilityResolver = GlassCapabilityResolver()
    ) {
        self.accent = accent
        self.cornerRadius = cornerRadius
        self.capabilityResolver = capabilityResolver
    }

    var body: some View {
        let capability = capabilityResolver.capability()
        let renderer = GlassStyleRenderer(capability: capability, accent: accent)

        ZStack {
            switch capability {
            case .tahoeNative:
                if #available(macOS 26.0, *) {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(.clear)
                        .glassEffect(
                            .regular.tint(accent.glassTint.opacity(0.55)).interactive(),
                            in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        )
                        .backgroundExtensionEffect()

                    TahoeGlassBackground(accent: accent, cornerRadius: cornerRadius)
                        .allowsHitTesting(false)
                } else {
                    legacyFallback(renderer: renderer)
                }
            case .legacyFallback:
                legacyFallback(renderer: renderer)
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .stroke(renderer.borderTint, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(renderer.shadowOpacity), radius: 12, x: 0, y: 8)
    }

    @ViewBuilder
    private func legacyFallback(renderer: GlassStyleRenderer) -> some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.ultraThinMaterial)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(renderer.baseTint)
            )
    }
}

@available(macOS 26.0, *)
private struct TahoeGlassBackground: NSViewRepresentable {
    let accent: NoteAccent
    let cornerRadius: CGFloat

    func makeNSView(context: Context) -> TahoeGlassContainer {
        let view = TahoeGlassContainer(frame: .zero)
        view.apply(accent: accent, cornerRadius: cornerRadius)
        return view
    }

    func updateNSView(_ nsView: TahoeGlassContainer, context: Context) {
        nsView.apply(accent: accent, cornerRadius: cornerRadius)
    }
}

@available(macOS 26.0, *)
private final class TahoeGlassContainer: NSGlassEffectContainerView {
    private let glassView = NSGlassEffectView(frame: .zero)

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        wantsLayer = true
        spacing = 8
        contentView = glassView
        glassView.autoresizingMask = [.width, .height]
        glassView.frame = bounds
    }

    required init?(coder: NSCoder) {
        nil
    }

    override func layout() {
        super.layout()
        glassView.frame = bounds
    }

    func apply(accent: NoteAccent, cornerRadius: CGFloat) {
        glassView.style = .regular
        glassView.cornerRadius = cornerRadius
        glassView.tintColor = accent.nsGlassTint
    }
}
