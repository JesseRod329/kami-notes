import XCTest
@testable import KAMINotes

@MainActor
final class NoteStoreTests: XCTestCase {
    func test_fallback_document_is_written_when_load_fails() {
        let persistence = MockPersistence(initialLoadError: NotePersistenceError.missingFile)
        let store = NoteStore(persistence: persistence)

        XCTAssertTrue(store.markdown.isEmpty)
        XCTAssertEqual(persistence.savedDocuments.count, 1)
    }

    func test_autosave_runs_after_markdown_update() async {
        let persistence = MockPersistence(initialDocument: NoteDocument())
        let store = NoteStore(persistence: persistence)

        store.updateMarkdown("quick thought")

        try? await Task.sleep(nanoseconds: 600_000_000)

        XCTAssertEqual(persistence.savedDocuments.last?.markdown, "quick thought")
    }

    func test_autosave_runs_after_glass_amount_and_highlighter_change() async {
        let persistence = MockPersistence(initialDocument: NoteDocument())
        let store = NoteStore(persistence: persistence)

        store.setGlassAmount(0.88)
        store.setHighlighterPreset(.purple)

        try? await Task.sleep(nanoseconds: 600_000_000)

        guard let saved = persistence.savedDocuments.last else {
            XCTFail("Expected autosave to produce at least one document")
            return
        }

        XCTAssertEqual(saved.glassAmount, 0.88, accuracy: 0.0001)
        XCTAssertEqual(saved.highlighterPreset, .purple)
    }
}

private final class MockPersistence: NotePersisting {
    var savedDocuments: [NoteDocument] = []
    private let initialLoadError: Error?
    private let initialDocument: NoteDocument

    init(initialDocument: NoteDocument = NoteDocument(), initialLoadError: Error? = nil) {
        self.initialDocument = initialDocument
        self.initialLoadError = initialLoadError
    }

    func load() throws -> NoteDocument {
        if let initialLoadError {
            throw initialLoadError
        }
        return initialDocument
    }

    func save(_ doc: NoteDocument) throws {
        savedDocuments.append(doc)
    }
}
