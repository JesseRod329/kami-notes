import XCTest
@testable import KAMINotes

final class NotePersistenceTests: XCTestCase {
    func test_save_and_load_roundtrip() throws {
        let tempDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        let fileURL = tempDir.appendingPathComponent("note.json")

        let persistence = NotePersistence(fileURL: fileURL)
        let document = NoteDocument(
            markdown: "# Hello",
            visualMode: .glass,
            accent: .blue,
            editorMode: .preview,
            glassAmount: 0.82,
            highlighterPreset: .purple
        )

        try persistence.save(document)
        let loaded = try persistence.load()

        XCTAssertEqual(loaded.markdown, document.markdown)
        XCTAssertEqual(loaded.visualMode, document.visualMode)
        XCTAssertEqual(loaded.accent, document.accent)
        XCTAssertEqual(loaded.editorMode, document.editorMode)
        XCTAssertEqual(loaded.glassAmount, document.glassAmount, accuracy: 0.0001)
        XCTAssertEqual(loaded.highlighterPreset, document.highlighterPreset)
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

    func test_load_uses_defaults_when_new_fields_missing_from_legacy_json() throws {
        let tempDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        let fileURL = tempDir.appendingPathComponent("legacy-note.json")

        let legacyJSON = """
        {
          "id" : "\(UUID().uuidString)",
          "markdown" : "legacy note",
          "visualMode" : "sticky",
          "accent" : "yellow",
          "editorMode" : "edit",
          "updatedAt" : "2026-02-06T00:00:00Z"
        }
        """
        guard let legacyData = legacyJSON.data(using: .utf8) else {
            XCTFail("Failed to encode legacy JSON fixture")
            return
        }
        try legacyData.write(to: fileURL, options: [.atomic])

        let persistence = NotePersistence(fileURL: fileURL)
        let loaded = try persistence.load()

        XCTAssertEqual(loaded.markdown, "legacy note")
        XCTAssertEqual(loaded.glassAmount, 0.65, accuracy: 0.0001)
        XCTAssertEqual(loaded.highlighterPreset, .yellow)
    }
}
