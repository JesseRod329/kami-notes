import SwiftUI

struct NotePanelView: View {
    @EnvironmentObject private var panelState: PanelState
    @EnvironmentObject private var noteStore: NoteStore

    let onRequestClose: () -> Void

    private var markdownBinding: Binding<String> {
        Binding(
            get: { noteStore.markdown },
            set: {
                noteStore.updateMarkdown($0)
                panelState.contentDidChange()
            }
        )
    }

    private var visualModeBinding: Binding<NoteVisualMode> {
        Binding(
            get: { noteStore.visualMode },
            set: {
                noteStore.setVisualMode($0)
                panelState.contentDidChange()
            }
        )
    }

    private var accentBinding: Binding<NoteAccent> {
        Binding(
            get: { noteStore.accent },
            set: {
                noteStore.setAccent($0)
                panelState.contentDidChange()
            }
        )
    }

    private var editorModeBinding: Binding<EditorMode> {
        Binding(
            get: { noteStore.editorMode },
            set: {
                noteStore.setEditorMode($0)
                if $0 == .preview {
                    panelState.setEditorFocused(false)
                }
                panelState.contentDidChange()
            }
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.horizontal, 14)
                .padding(.top, 12)
                .padding(.bottom, 10)

            Divider().overlay(Color.primary.opacity(0.08))

            Group {
                if noteStore.editorMode == .edit {
                    StickyNoteEditorView(
                        markdown: markdownBinding,
                        visualMode: noteStore.visualMode,
                        accent: noteStore.accent,
                        onFocusChange: { focused in
                            panelState.setEditorFocused(focused)
                        }
                    )
                } else {
                    MarkdownPreviewView(
                        markdown: noteStore.markdown,
                        visualMode: noteStore.visualMode,
                        accent: noteStore.accent
                    )
                    .onAppear {
                        panelState.setEditorFocused(false)
                    }
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: NotchGeometry.panelSize.width, height: NotchGeometry.panelSize.height)
        .background(panelBackground)
        .clipShape(RoundedRectangle(cornerRadius: NotchGeometry.panelCornerRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: NotchGeometry.panelCornerRadius, style: .continuous)
                .strokeBorder(Color.white.opacity(noteStore.visualMode == .glass ? 0.22 : 0.12), lineWidth: 1)
        )
        .onHover { inside in
            panelState.setPointerInside(inside)
        }
        .accessibilityIdentifier("note-panel-root")
    }

    private var header: some View {
        HStack(spacing: 10) {
            Label("KAMI NOTES", systemImage: "note.text")
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(noteStore.visualMode == .sticky ? noteStore.accent.stickyForeground : Color.primary)

            Spacer(minLength: 10)

            Picker("Editor Mode", selection: editorModeBinding) {
                Text("Edit").tag(EditorMode.edit)
                Text("Preview").tag(EditorMode.preview)
            }
            .labelsHidden()
            .pickerStyle(.segmented)
            .frame(width: 150)
            .accessibilityIdentifier("editor-mode-picker")

            Picker("Visual", selection: visualModeBinding) {
                Text("Sticky").tag(NoteVisualMode.sticky)
                Text("Glass").tag(NoteVisualMode.glass)
            }
            .labelsHidden()
            .pickerStyle(.segmented)
            .frame(width: 130)
            .accessibilityIdentifier("visual-mode-picker")

            Picker("Accent", selection: accentBinding) {
                ForEach(NoteAccent.allCases, id: \.self) { accent in
                    Text(accent.rawValue.capitalized).tag(accent)
                }
            }
            .labelsHidden()
            .frame(width: 108)
            .accessibilityIdentifier("accent-picker")

            Button {
                onRequestClose()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
            .help("Close")
            .accessibilityIdentifier("close-panel-button")
        }
    }

    @ViewBuilder
    private var panelBackground: some View {
        if noteStore.visualMode == .sticky {
            RoundedRectangle(cornerRadius: NotchGeometry.panelCornerRadius, style: .continuous)
                .fill(noteStore.accent.stickyBackground)
                .shadow(color: .black.opacity(0.16), radius: 10, x: 0, y: 8)
        } else {
            GlassMaterialView(accent: noteStore.accent, cornerRadius: NotchGeometry.panelCornerRadius)
        }
    }
}
