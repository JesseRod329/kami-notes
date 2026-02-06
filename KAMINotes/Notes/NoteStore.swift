import Combine
import Foundation

@MainActor
final class NoteStore: ObservableObject {
    @Published private(set) var documentID: UUID
    @Published var markdown: String
    @Published var visualMode: NoteVisualMode
    @Published var accent: NoteAccent
    @Published var editorMode: EditorMode
    @Published private(set) var updatedAt: Date

    private let persistence: NotePersisting
    private var cancellables: Set<AnyCancellable> = []

    init(persistence: NotePersisting = NotePersistence()) {
        self.persistence = persistence
        let bootstrap = NoteStore.bootstrap(using: persistence)
        documentID = bootstrap.id
        markdown = bootstrap.markdown
        visualMode = bootstrap.visualMode
        accent = bootstrap.accent
        editorMode = bootstrap.editorMode
        updatedAt = bootstrap.updatedAt

        bindAutosave()
    }

    var isMarkdownEmpty: Bool {
        markdown.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func updateMarkdown(_ text: String) {
        markdown = text
        updatedAt = Date()
    }

    func setVisualMode(_ mode: NoteVisualMode) {
        visualMode = mode
        updatedAt = Date()
    }

    func setAccent(_ value: NoteAccent) {
        accent = value
        updatedAt = Date()
    }

    func setEditorMode(_ mode: EditorMode) {
        editorMode = mode
        updatedAt = Date()
    }

    func reload() {
        let loaded = NoteStore.bootstrap(using: persistence)
        documentID = loaded.id
        markdown = loaded.markdown
        visualMode = loaded.visualMode
        accent = loaded.accent
        editorMode = loaded.editorMode
        updatedAt = loaded.updatedAt
    }

    private func bindAutosave() {
        Publishers.CombineLatest4(
            $markdown.removeDuplicates(),
            $visualMode.removeDuplicates(),
            $accent.removeDuplicates(),
            $editorMode.removeDuplicates()
        )
        .dropFirst()
        .debounce(for: .milliseconds(250), scheduler: DispatchQueue.main)
        .sink { [weak self] _, _, _, _ in
            self?.persistCurrentState()
        }
        .store(in: &cancellables)
    }

    private func persistCurrentState() {
        let doc = NoteDocument(
            id: documentID,
            markdown: markdown,
            visualMode: visualMode,
            accent: accent,
            editorMode: editorMode,
            updatedAt: Date()
        )
        updatedAt = doc.updatedAt

        do {
            try persistence.save(doc)
        } catch {
            NSLog("[KAMINotes] Failed to save note: \(error.localizedDescription)")
        }
    }

    private static func bootstrap(using persistence: NotePersisting) -> NoteDocument {
        do {
            return try persistence.load()
        } catch {
            let fallback = NoteDocument()
            do {
                try persistence.save(fallback)
            } catch {
                NSLog("[KAMINotes] Failed to write fallback note: \(error.localizedDescription)")
            }
            return fallback
        }
    }
}
