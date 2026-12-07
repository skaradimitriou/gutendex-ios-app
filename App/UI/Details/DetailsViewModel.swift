import SwiftUI
import Observation

@MainActor
@Observable
final class DetailsViewModel {
    
    var book: Book?
    
    private let bookRepository: BookRepository
    
    init(bookRepository: BookRepository){
        self.bookRepository = bookRepository
    }
    
    func getBookById(id: Int) async {
        Task {
            do {
                let fetchedBook = try await bookRepository.getBookById(id: id)
                book = fetchedBook
            } catch {
                print("Error: \(error)")
            }
        }
    }
}
