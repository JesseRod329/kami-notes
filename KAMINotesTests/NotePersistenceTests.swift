import XCTest
@testable import KAMINotes

final class NotePersistenceTests: XCTestCase {
    func test_save_and_load_roundtrip() throws {
        let tempDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        let fileURL = tempDir.appendingPathComponent("note.json")

        let persistence = NotePersistence(fileURL: fileURL)
        let document = NoteDocument(markdown: "# Hello", visualMode: .glass, accent: .blue, editorMode: .preview)

        try persistence.save(document)
        let loaded = try persistence.load()

        XCTAssertEqual(loaded.markdown, document.markdown)
        XCTAssertEqual(loaded.visualMode, document.visualMode)
        XCTAssertEqual(loaded.accent, document.accent)
        XCTAssertEqual(loaded.editorMode, document.editorMode)
    }

    func test_load_throws_missing_file_when_not_present() throws {
        let tempDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        let fileURL = tempDir.appendingPathComponent("missing.json")

        let persistence = NotePersistence(fileURL: fileURL)
        XCTAssertThrowsError(try persistence.load()) { error in
            guard case NotePersistenceError.missingFile = error else {
                XCTFail("Expected missing file error")
                return
            }
        }
    }
}
