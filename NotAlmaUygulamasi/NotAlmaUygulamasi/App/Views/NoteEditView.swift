import SwiftUI

struct NoteEditView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var viewModel: NoteViewModel

    private let note: Note?

    @State private var title: String = ""
    @State private var content: String = ""

    init(note: Note? = nil, viewModel: NoteViewModel) {
        self.note = note
        _viewModel = ObservedObject(wrappedValue: viewModel)
        _title = State(initialValue: note?.title ?? "")
        _content = State(initialValue: note?.content ?? "")
    }

    var body: some View {
        Form {
            Section {
                TextField("Not Başlığı", text: $title)

                TextEditor(text: $content)
                    .frame(minHeight: 240)
            }

            if let note {
                Section {
                    LabeledContent("Oluşturulma", value: formatDate(note.createdAt))
                    LabeledContent("Son güncelleme", value: formatDate(note.updatedAt))
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
        }
        .navigationTitle(note == nil ? "Yeni Not" : "Notu Düzenle")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("İptal", role: .cancel) {
                    dismiss()
                }
            }

            ToolbarItem(placement: .confirmationAction) {
                Button("Kaydet", action: saveNote)
                    .disabled(!canSave)
            }
        }
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func saveNote() {
        if let note {
            viewModel.updateNote(note, title: title, content: content)
        } else {
            viewModel.addNote(title: title, content: content)
        }
        dismiss()
    }

    private func formatDate(_ date: Date) -> String {
        date.formatted(date: .abbreviated, time: .shortened)
    }
}

#Preview {
    NavigationStack {
        NoteEditView(viewModel: NoteViewModel())
    }
}
