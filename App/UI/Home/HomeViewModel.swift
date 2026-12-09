import SwiftUI
import Combine


@MainActor
@Observable
final class BooksViewModel: ObservableObject {
    
    var books: [Book] = []
    
    private let bookRepository: BookRepository
    
    init(bookRepository: BookRepository){
        self.bookRepository = bookRepository
    }
    
    func loadBooks() async {
        do {
            books = try await bookRepository.getCachedBooks()
            print("Number of booksin local db: \(books.count)")
            
            // Sync latest from remote & reload cache
            books = try await bookRepository.refreshBooks()
            print("Number of books now: \(books.count)")
        } catch {
            print("Error: \(error)")
        }
    }
}
