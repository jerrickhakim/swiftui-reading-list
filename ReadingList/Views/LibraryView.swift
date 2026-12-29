import SwiftUI

struct LibraryView: View {
    @Environment(Library.self) private var library
    @State private var isAdding = false

    var body: some View {
        @Bindable var library = library

        NavigationStack {
            List {
                Section {
                    Toggle("Hide finished books", isOn: $library.hidesFinished.animation())
                }

                Section("Books") {
                    ForEach(library.visibleBooks) { book in
                        NavigationLink(value: book.id) {
                            BookRow(book: book)
                        }
                    }
                }

                Section {
                    Text("\(library.finishedCount) of \(library.books.count) finished")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Reading List")
            .navigationDestination(for: Book.ID.self) { id in
                BookView(id: id)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Book", systemImage: "plus") { isAdding = true }
                }
            }
            .sheet(isPresented: $isAdding) {
                AddBookView()
            }
        }
    }
}

#Preview {
    LibraryView()
        .environment(Library())
}
