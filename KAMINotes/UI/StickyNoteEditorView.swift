import SwiftUI

struct StickyNoteEditorView: View {
    @Binding var markdown: String
    let visualMode: NoteVisualMode
    let accent: NoteAccent
    let onFocusChange: (Bool) -> Void

    @FocusState private var isFocused: Bool

    var body: some View {
        TextEditor(text: $markdown)
            .font(.system(.body, design: .rounded))
            .padding(10)
            .scrollContentBackground(.hidden)
            .background(editorBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .focused($isFocused)
            .onChange(of: isFocused) { _, focused in
                onFocusChange(focused)
            }
            .onAppear {
                onFocusChange(true)
                DispatchQueue.main.async {
                    isFocused = true
                }
            }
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
