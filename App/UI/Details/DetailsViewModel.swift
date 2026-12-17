import SwiftUI
import Observation

@MainActor
@Observable
final class DetailsViewModel {
    
    var state : DetailsUiState = DetailsUiState.loading
    
    private let bookRepository: BookRepository
    
    init(bookRepository: BookRepository){
        self.bookRepository = bookRepository
    }
    
    func getBookById(id: Int) async {
        do {
            state = DetailsUiState.loading
            guard let book = try await bookRepository.getBookById(id: id) else {
                state = DetailsUiState.error
                return
            }
            state = DetailsUiState.content(book: book)
        } catch {
            state = DetailsUiState.error
        }
    }
}
