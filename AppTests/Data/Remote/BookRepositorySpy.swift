import Foundation
@testable import GutendexIosApp

final class BookRepositorySpy: BookRepository, @unchecked Sendable {
    
    var cachedBooksResult: Result<[Book], Error> = .success([])
    var refreshBooksResult: Result<[Book], Error> = .success([])
    var bookByIdResult: Result<Book?, Error> = .success(nil)
    
    private(set) var getCachedBooksCalls = 0
    private(set) var refreshBooksCalls = 0
    private(set) var requestedBookIDs: [Int] = []
    
    func getCachedBooks() async throws -> [Book] {
        getCachedBooksCalls += 1
        return try cachedBooksResult.get()
    }
    
    func refreshBooks() async throws -> [Book] {
        refreshBooksCalls += 1
        return try refreshBooksResult.get()
    }
    
    func getBookById(id: Int) async throws -> Book? {
        requestedBookIDs.append(id)
        return try bookByIdResult.get()
    }
}
