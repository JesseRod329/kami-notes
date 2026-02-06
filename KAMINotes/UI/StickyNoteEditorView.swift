import SwiftUI

struct StickyNoteEditorView: View {
    @Binding var markdown: String
    let visualMode: NoteVisualMode
    let accent: NoteAccent
    let highlighterPreset: HighlighterPreset
    let onFocusChange: (Bool) -> Void

    var body: some View {
        HighlighterTextView(
            text: $markdown,
            highlighterPreset: highlighterPreset,
            onFocusChange: onFocusChange
        )
            .padding(10)
            .background(editorBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .accessibilityIdentifier("markdown-editor")
    }

    @ViewBuilder
    private var editorBackground: some View {
        if visualMode == .sticky {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(accent.stickyBackground.opacity(0.72))
        } else {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white.opacity(0.06))
        }
    }
}
