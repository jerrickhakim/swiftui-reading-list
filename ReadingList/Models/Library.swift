import Foundation
import Observation

/// Every book, and what the list shows of them.
@Observable
final class Library {
    var books = Book.samples
    var hidesFinished = false

    var visibleBooks: [Book] {
        hidesFinished ? books.filter { !$0.isFinished } : books
    }

    var finishedCount: Int {
        books.filter(\.isFinished).count
    }

    func book(_ id: Book.ID) -> Book? {
        books.first { $0.id == id }
    }

    func add(title: String, author: String, pages: Int) {
        books.append(Book(title: title, author: author, pages: pages))
    }

    func read(_ pages: Int, of id: Book.ID) {
        update(id) { $0.currentPage = min(max($0.currentPage + pages, 0), $0.pages) }
    }

    func setFinished(_ finished: Bool, _ id: Book.ID) {
        update(id) { $0.currentPage = finished ? $0.pages : 0 }
    }

    func setNotes(_ notes: String, _ id: Book.ID) {
        update(id) { $0.notes = notes }
    }

    func remove(_ id: Book.ID) {
        books.removeAll { $0.id == id }
    }

    private func update(_ id: Book.ID, _ change: (inout Book) -> Void) {
        guard let index = books.firstIndex(where: { $0.id == id }) else { return }
        change(&books[index])
    }
}
