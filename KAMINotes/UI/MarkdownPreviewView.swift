import SwiftUI

struct MarkdownPreviewView: View {
    let markdown: String
    let visualMode: NoteVisualMode
    let accent: NoteAccent

    var body: some View {
        ScrollView {
            Text(renderedMarkdown)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14)
                .foregroundStyle(visualMode == .sticky ? accent.stickyForeground : Color.primary)
        }
        .background(previewBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .accessibilityIdentifier("markdown-preview")
    }

    private var renderedMarkdown: AttributedString {
        let sanitized = sanitize(markdown)
        if let parsed = try? AttributedString(
            markdown: sanitized,
            options: .init(
                interpretedSyntax: .full,
                failurePolicy: .returnPartiallyParsedIfPossible
            )
        ) {
            return parsed
        }
        return AttributedString(sanitized)
    }

    @ViewBuilder
    private var previewBackground: some View {
        if visualMode == .sticky {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(accent.stickyBackground.opacity(0.72))
        } else {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white.opacity(0.05))
        }
    }

    private func sanitize(_ raw: String) -> String {
        raw
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
    }
}
