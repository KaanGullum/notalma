import Combine
import Foundation

@MainActor
final class NoteViewModel: ObservableObject {
    @Published private(set) var notes: [Note] = []
    @Published var errorMessage: String?

    private let store: NoteStoring

    init(store: NoteStoring = UserDefaultsNoteStore()) {
        self.store = store
        loadNotes()
    }

    func addNote(title: String, content: String) {
        let newNote = Note(
            title: normalized(title),
            content: normalized(content)
        )
        notes.insert(newNote, at: 0)
        persistNotes()
    }

    func updateNote(_ note: Note, title: String, content: String) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].update(
                updatedTitle: normalized(title),
                updatedContent: normalized(content)
            )
            persistNotes()
        }
    }

    func deleteNote(_ note: Note) {
        notes.removeAll { $0.id == note.id }
        persistNotes()
    }

    func deleteNotes(at offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            guard notes.indices.contains(index) else { continue }
            notes.remove(at: index)
        }
        persistNotes()
    }

    func clearError() {
        errorMessage = nil
    }

    private func loadNotes() {
        do {
            notes = try store.loadNotes().sorted { $0.updatedAt > $1.updatedAt }
        } catch {
            errorMessage = "Notlar yüklenemedi: \(error.localizedDescription)"
        }
    }

    private func persistNotes() {
        do {
            try store.saveNotes(notes)
        } catch {
            errorMessage = "Notlar kaydedilemedi: \(error.localizedDescription)"
        }
    }

    private func normalized(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
