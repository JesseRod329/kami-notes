import Foundation

protocol NotePersisting {
    func load() throws -> NoteDocument
    func save(_ doc: NoteDocument) throws
}

enum NotePersistenceError: Error {
    case missingFile
}

final class NotePersistence: NotePersisting {
    let fileURL: URL
    private let fileManager: FileManager
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    init(fileURL: URL = NotePersistence.defaultFileURL(), fileManager: FileManager = .default) {
        self.fileURL = fileURL
        self.fileManager = fileManager

        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        self.encoder = encoder

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        self.decoder = decoder
    }

    func load() throws -> NoteDocument {
        guard fileManager.fileExists(atPath: fileURL.path) else {
            throw NotePersistenceError.missingFile
        }

        let data = try Data(contentsOf: fileURL)
        return try decoder.decode(NoteDocument.self, from: data)
    }

    func save(_ doc: NoteDocument) throws {
        try ensureParentDirectory()
        let data = try encoder.encode(doc)
        try data.write(to: fileURL, options: [.atomic])
    }

    private func ensureParentDirectory() throws {
        let directory = fileURL.deletingLastPathComponent()
        if !fileManager.fileExists(atPath: directory.path) {
            try fileManager.createDirectory(at: directory, withIntermediateDirectories: true)
        }
    }

    static func defaultFileURL() -> URL {
        let environment = ProcessInfo.processInfo.environment
        if let overridePath = environment["KAMINOTES_NOTE_PATH"], !overridePath.isEmpty {
            return URL(fileURLWithPath: overridePath, isDirectory: false)
        }

        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? URL(fileURLWithPath: NSHomeDirectory()).appendingPathComponent("Library/Application Support", isDirectory: true)
        return appSupport
            .appendingPathComponent("KAMINotes", isDirectory: true)
            .appendingPathComponent("note.json", isDirectory: false)
    }
}
