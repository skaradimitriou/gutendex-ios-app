import Foundation
import SwiftData

final class BookRepositoryImpl: BookRepository {
    
    func getBooks() async throws -> [Book] {
        let url = URL(string: "https://gutendex.com/books")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(BookResponseDto.self, from: data)
        let domainModels = response.results.map { $0.toBook()}
        return domainModels
    }
}
