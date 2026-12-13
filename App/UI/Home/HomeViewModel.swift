import SwiftUI
import Combine


@MainActor
@Observable
final class BooksViewModel: ObservableObject {
    
    var state: HomeUiState = HomeUiState.loading
    
    private let bookRepository: BookRepository
    
    init(bookRepository: BookRepository){
        self.bookRepository = bookRepository
    }
    
    func loadBooks() async {
        do {
            let cachedBooks = try await bookRepository.getCachedBooks()
            
            state = HomeUiState.content(books: cachedBooks)
            print("Number of booksin local db: \(cachedBooks.count)")
            
            // Sync latest from remote & reload cache
            let refreshedBooks = try await bookRepository.refreshBooks()
            state = HomeUiState.content(books: refreshedBooks)
            print("Number of books now: \(refreshedBooks.count)")
        } catch {
            state = HomeUiState.error
            print("Error: \(error)")
        }
    }
}
