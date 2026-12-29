import Foundation

struct Book: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var author: String
    var pages: Int
    var currentPage = 0
    var notes = ""

    var isFinished: Bool { currentPage >= pages }
    var progress: Double { pages > 0 ? Double(currentPage) / Double(pages) : 0 }
}

extension Book {
    static let samples = [
        Book(title: "The Left Hand of Darkness", author: "Ursula K. Le Guin", pages: 304, currentPage: 120),
        Book(title: "Frankenstein", author: "Mary Shelley", pages: 280, currentPage: 280),
        Book(title: "The Time Machine", author: "H. G. Wells", pages: 118),
        Book(title: "Kindred", author: "Octavia E. Butler", pages: 287, currentPage: 45),
    ]
}
