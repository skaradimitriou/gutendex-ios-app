import Testing
import Foundation
@testable import GutendexIosApp

@MainActor
struct DetailsViewModelTests {
    
    private let spy = BookRepositorySpy()
    
    @Test
    func givenScreenIsLoading_whenRendering_thenExpectLoadingScreenState() {
        let sut = DetailsViewModel(bookRepository: spy)
        
        #expect(sut.state == .loading)
    }
    
    @Test
    func givenScreenIsLoading_whenCallingGetBookByIdAndFails_thenExpectErrorScreenState() async {
        spy.bookByIdResult = .failure(URLError(.notConnectedToInternet))
        
        let sut = DetailsViewModel(bookRepository: spy)
        
        await sut.getBookById(id: 123)
        
        #expect(sut.state == .error)
        #expect(spy.requestedBookIDs == [123])
    }
    
    @Test
    func givenScreenIsLoading_whenCallingGetBookByIdAndSucceeds_thenExpectContentScreenState() async {
        let book = getDummyBook(id: 1)
        spy.bookByIdResult = .success(book)
        
        let sut = DetailsViewModel(bookRepository: spy)
        
        await sut.getBookById(id: 1)
        
        #expect(sut.state == .content(book: book))
        #expect(spy.requestedBookIDs == [1])
    }
}
