import CoreData

internal enum BookEntityMapper {
    
    @discardableResult
    nonisolated static func toEntity(
        _ author: Author,
        in context: NSManagedObjectContext
    ) -> AuthorEntity {
        let entity = AuthorEntity(context: context)
        entity.id = author.id
        entity.name = author.name
        entity.birthYear = Int32(author.birthYear)
        entity.deathYear = Int32(author.deathYear)
        return entity
    }
    
    @discardableResult
    nonisolated static func toEntity(_ book: Book, in context: NSManagedObjectContext) -> BookEntity {
        let entity = BookEntity(context: context)
        entity.id = Int32(book.id)
        
        entity.title = book.title
        
        let authorEntities = book.authors.map { author in
            toEntity(author, in: context)
        }
        entity.authors = NSSet(array: authorEntities)
        
        entity.summary = book.summary
        entity.subjects = book.subjects as NSArray
        entity.languages = book.languages as NSArray
        entity.downloadCount = Int32(book.downloadCount)
        entity.imageUrl = book.imageUrl
        entity.openUrl = book.openUrl
        return entity
    }
    
    static func toAuthor(_ entity: AuthorEntity) -> Author? {
        guard let id = entity.id,
              let name = entity.name else {
            return nil
        }
        
        return Author(
            id: id,
            name: name,
            birthYear: Int(entity.birthYear),
            deathYear: Int(entity.deathYear)
        )
    }
    
    static func toBook(entity: BookEntity) -> Book? {
        guard let title = entity.title,
              let summary = entity.summary,
              let imageUrl = entity.imageUrl,
              let openUrl = entity.openUrl else {
            return nil
        }
        
        let authorEntities = (entity.authors as? Set<AuthorEntity>) ?? []
        let authors = authorEntities
            .compactMap(toAuthor)
        
        let subjects = entity.subjects as? [String] ?? []
        let languages = entity.languages as? [String] ?? []
        
        return Book(
            id: Int(entity.id),
            title: title,
            authors: authors,
            summary: summary,
            subjects: subjects,
            languages: languages,
            downloadCount: Int(entity.downloadCount),
            imageUrl: imageUrl,
            openUrl: openUrl
        )
    }
}
