import FactoryKit

extension Container {
    
    var persistence: Factory<PersistenceController> {
        self { PersistenceController() }
            .singleton
    }
    
    var repository : Factory<BookRepository> {
        self { BookRepositoryImpl(container: self.persistence().container) }
            .singleton
    }
    
    var booksViewModel: Factory<BooksViewModel> {
        self { BooksViewModel(bookRepository: self.repository()) }
    }
    
    var detailsViewModel: Factory<DetailsViewModel> {
        self { DetailsViewModel(bookRepository: self.repository()) }
    }
}
