import SwiftUI
import Combine


@MainActor
final class BooksViewModel: ObservableObject {
    
    
    @Published var books: [Book] = []
    
    private let bookRepository: BookRepository
    
    init(bookRepository: BookRepository){
        self.bookRepository = bookRepository
    }
    
    func loadBooks() async {
        do {
            books = bookRepository.getBooks()
        } catch {
            // handle error later on
        }
    }
}
