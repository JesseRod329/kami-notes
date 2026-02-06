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

enum HighlighterPreset: String, Codable, CaseIterable {
    case yellow
    case pink
    case orange
    case mint
    case blue
    case purple
}

struct NoteDocument: Codable, Equatable {
    let id: UUID
    var markdown: String
    var visualMode: NoteVisualMode
    var accent: NoteAccent
    var editorMode: EditorMode
    var glassAmount: Double
    var highlighterPreset: HighlighterPreset
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        markdown: String = "",
        visualMode: NoteVisualMode = .sticky,
        accent: NoteAccent = .yellow,
        editorMode: EditorMode = .edit,
        glassAmount: Double = 0.65,
        highlighterPreset: HighlighterPreset = .yellow,
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.markdown = markdown
        self.visualMode = visualMode
        self.accent = accent
        self.editorMode = editorMode
        self.glassAmount = NoteDocument.clampGlassAmount(glassAmount)
        self.highlighterPreset = highlighterPreset
        self.updatedAt = updatedAt
    }

    var isEmpty: Bool {
        markdown.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private enum CodingKeys: String, CodingKey {
        case id
        case markdown
        case visualMode
        case accent
        case editorMode
        case glassAmount
        case highlighterPreset
        case updatedAt
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        let markdown = try container.decodeIfPresent(String.self, forKey: .markdown) ?? ""
        let visualMode = try container.decodeIfPresent(NoteVisualMode.self, forKey: .visualMode) ?? .sticky
        let accent = try container.decodeIfPresent(NoteAccent.self, forKey: .accent) ?? .yellow
        let editorMode = try container.decodeIfPresent(EditorMode.self, forKey: .editorMode) ?? .edit
        let glassAmount = try container.decodeIfPresent(Double.self, forKey: .glassAmount) ?? 0.65
        let highlighterPreset = try container.decodeIfPresent(HighlighterPreset.self, forKey: .highlighterPreset) ?? .yellow
        let updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt) ?? Date()

        self.init(
            id: id,
            markdown: markdown,
            visualMode: visualMode,
            accent: accent,
            editorMode: editorMode,
            glassAmount: glassAmount,
            highlighterPreset: highlighterPreset,
            updatedAt: updatedAt
        )
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(markdown, forKey: .markdown)
        try container.encode(visualMode, forKey: .visualMode)
        try container.encode(accent, forKey: .accent)
        try container.encode(editorMode, forKey: .editorMode)
        try container.encode(NoteDocument.clampGlassAmount(glassAmount), forKey: .glassAmount)
        try container.encode(highlighterPreset, forKey: .highlighterPreset)
        try container.encode(updatedAt, forKey: .updatedAt)
    }

    private static func clampGlassAmount(_ value: Double) -> Double {
        min(max(value, 0), 1)
    }
}
