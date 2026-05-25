import Foundation

protocol NoteStoring {
    func loadNotes() throws -> [Note]
    func saveNotes(_ notes: [Note]) throws
}

struct UserDefaultsNoteStore: NoteStoring {
    private let key: String
    private let userDefaults: UserDefaults

    init(key: String = "savedNotes", userDefaults: UserDefaults = .standard) {
        self.key = key
        self.userDefaults = userDefaults
    }

    func loadNotes() throws -> [Note] {
        guard let data = userDefaults.data(forKey: key) else {
            return []
        }

        return try JSONDecoder().decode([Note].self, from: data)
    }

    func saveNotes(_ notes: [Note]) throws {
        let data = try JSONEncoder().encode(notes)
        userDefaults.set(data, forKey: key)
    }
}
