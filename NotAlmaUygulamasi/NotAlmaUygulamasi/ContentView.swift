import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = NoteViewModel()
    @State private var showingAddNote = false
    @State private var showingInfo = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color(UIColor.systemGroupedBackground)
                    .ignoresSafeArea()

                if viewModel.notes.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "note.text")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("Henüz bir not yok")
                            .font(.title)
                            .foregroundColor(.secondary)
                        Text("+ Hemen yeni not ekleyin")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                } else {
                    List {
                        ForEach(viewModel.notes) { note in
                            NavigationLink(destination: NoteEditView(note: note, viewModel: viewModel)) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(note.displayTitle)
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                        .lineLimit(1)
                                    Text(note.content)
                                        .font(.body)
                                        .foregroundColor(.secondary)
                                        .lineLimit(2)
                                    Text(formatDate(note.updatedAt))
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                        .onDelete(perform: viewModel.deleteNotes)
                    }
                }
            }
            .navigationTitle("Notlar")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        showingInfo = true
                    } label: {
                        Image(systemName: "info.circle")
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddNote = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddNote) {
                NavigationStack {
                    NoteEditView(viewModel: viewModel)
                }
            }
            .alert("Uygulama Hakkında", isPresented: $showingInfo) {
                Button("Tamam", role: .cancel) {}
            } message: {
                Text("Not Alma Uygulaması v1.0")
            }
            .alert("Hata", isPresented: errorAlertBinding) {
                Button("Tamam", role: .cancel) {
                    viewModel.clearError()
                }
            } message: {
                Text(viewModel.errorMessage ?? "Bilinmeyen hata")
            }
        }
    }

    private var errorAlertBinding: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { isPresented in
                if !isPresented {
                    viewModel.clearError()
                }
            }
        )
    }

    private func formatDate(_ date: Date) -> String {
        date.formatted(date: .numeric, time: .shortened)
    }
}

#Preview {
    ContentView()
}
