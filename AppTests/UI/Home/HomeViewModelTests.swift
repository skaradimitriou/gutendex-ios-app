import Testing
import Foundation
@testable import GutendexIosApp

@MainActor
struct HomeViewModelTests {
    
    private let spy = BookRepositorySpy()
    
    @Test
        func givenScreenIsLoading_whenRendering_thenExpectLoadingScreenState() {
            let sut = BooksViewModel(bookRepository: spy)

            #expect(sut.state == .loading)
        }

        @Test
        func givenScreenIsLoading_whenCallingLoadBooksAndCacheFails_thenExpectErrorScreenState() async {
            spy.cachedBooksResult = .failure(URLError(.notConnectedToInternet))
            spy.refreshBooksResult = .success([getDummyBook(id: 2)])

            let sut = BooksViewModel(bookRepository: spy)

            await sut.loadBooks()

            #expect(sut.state == .error)
            #expect(spy.getCachedBooksCalls == 1)
            #expect(spy.refreshBooksCalls == 0)
        }

        @Test
        func givenScreenIsLoading_whenCallingLoadBooksAndRefreshFails_thenExpectErrorScreenState() async {
            spy.cachedBooksResult = .success([getDummyBook(id: 1)])
            spy.refreshBooksResult = .failure(URLError(.timedOut))

            let sut = BooksViewModel(bookRepository: spy)

            await sut.loadBooks()

            #expect(sut.state == .error)
            #expect(spy.getCachedBooksCalls == 1)
            #expect(spy.refreshBooksCalls == 1)
        }

        @Test
        func givenScreenIsLoading_whenCallingLoadBooksAndSucceeds_thenExpectContentScreenState() async {
            let cachedBooks = [getDummyBook(id: 1)]
            let refreshedBooks = [getDummyBook(id: 1), getDummyBook(id: 2)]
            spy.cachedBooksResult = .success(cachedBooks)
            spy.refreshBooksResult = .success(refreshedBooks)

            let sut = BooksViewModel(bookRepository: spy)

            await sut.loadBooks()

            #expect(sut.state == .content(books: refreshedBooks))
            #expect(spy.getCachedBooksCalls == 1)
            #expect(spy.refreshBooksCalls == 1)
        }
}
