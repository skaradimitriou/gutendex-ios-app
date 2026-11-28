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
        Task {
            do {
                books = try await bookRepository.getBooks()
                print("Number of books: \(books.count)")
            } catch {
                print("Error: \(error)")
            }
        }
    }
}
