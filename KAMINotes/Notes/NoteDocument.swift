import Foundation

enum NoteVisualMode: String, Codable, CaseIterable {
    case sticky
    case glass
}

enum NoteAccent: String, Codable, CaseIterable {
    case yellow
    case pink
    case green
    case blue
    case orange
}

enum EditorMode: String, Codable {
    case edit
    case preview
}

struct NoteDocument: Codable, Equatable {
    let id: UUID
    var markdown: String
    var visualMode: NoteVisualMode
    var accent: NoteAccent
    var editorMode: EditorMode
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        markdown: String = "",
        visualMode: NoteVisualMode = .sticky,
        accent: NoteAccent = .yellow,
        editorMode: EditorMode = .edit,
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.markdown = markdown
        self.visualMode = visualMode
        self.accent = accent
        self.editorMode = editorMode
        self.updatedAt = updatedAt
    }

    var isEmpty: Bool {
        markdown.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
