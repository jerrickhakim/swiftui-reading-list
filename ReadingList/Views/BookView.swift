import SwiftUI

struct BookView: View {
    let id: Book.ID

    @Environment(Library.self) private var library
    @Environment(\.dismiss) private var dismiss
    @State private var isConfirmingRemoval = false

    var body: some View {
        if let book = library.book(id) {
            Form {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Page \(book.currentPage) of \(book.pages)")
                            .font(.headline)
                        ProgressView(value: book.progress)
                    }
                    Button("Read 10 pages") {
                        withAnimation { library.read(10, of: id) }
                    }
                    .disabled(book.isFinished)
                    Toggle("Finished", isOn: finished(book))
                } header: {
                    Text(book.author)
                }

                Section("Notes") {
                    TextField("What did you think?", text: notes(book))
                }

                Section {
                    Button("Remove from list", role: .destructive) { isConfirmingRemoval = true }
                }
            }
            .navigationTitle(book.title)
            .navigationBarTitleDisplayMode(.inline)
            .alert("Remove this book?", isPresented: $isConfirmingRemoval) {
                Button("Cancel", role: .cancel) {}
                Button("Remove", role: .destructive) {
                    dismiss()
                    library.remove(id)
                }
            } message: {
                Text("Its progress and notes go with it.")
            }
        }
    }

    private func finished(_ book: Book) -> Binding<Bool> {
        Binding { book.isFinished } set: { library.setFinished($0, id) }
    }

    private func notes(_ book: Book) -> Binding<String> {
        Binding { book.notes } set: { library.setNotes($0, id) }
    }
}
