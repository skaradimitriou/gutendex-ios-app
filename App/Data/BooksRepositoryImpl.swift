import Foundation
import SwiftData
import CoreData

final class BookRepositoryImpl: BookRepository {
    
    private let container: NSPersistentContainer
    
    init(
        container: NSPersistentContainer,
    ) {
        self.container = container
        self.container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    func getCachedBooks() async throws -> [Book] {
        let context = container.viewContext
        return try await context.perform {
            let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
            let entities = try context.fetch(request)
            return entities.compactMap(BookEntityMapper.toBook)
        }
    }
    
    private func getBooks() async throws -> [Book] {
        let url = URL(string: "https://gutendex.com/books")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(BookResponseDto.self, from: data)
        let domainModels = response.results.map { $0.toBook()}
        return domainModels
    }
    
    func refreshBooks() async throws -> [Book] {
        do {
            let remoteBooks = try await getBooks()
            try await saveBooksInBackground(remoteBooks)
            return try await getCachedBooks()
        } catch {
            let cached = try await getCachedBooks()
            if !cached.isEmpty {
                return cached
            }
            throw error
        }
    }
    
    private func saveBooksInBackground(_ books: [Book]) async throws {
        let backgroundContext = container.newBackgroundContext()
        backgroundContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        
        try await backgroundContext.perform {
            for book in books {
                _ = BookEntityMapper.toEntity(book, in: backgroundContext)
            }
            if backgroundContext.hasChanges {
                try backgroundContext.save()
            }
        }
    }
    
    func getBookById(id: Int) async throws -> Book? {
        let context = container.viewContext
        return try await context.perform {
            let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", NSNumber(value: id))
            
            guard let entity = try context.fetch(request).first else {
                return nil
            }
            
            return BookEntityMapper.toBook(entity: entity)
        }
    }
}
