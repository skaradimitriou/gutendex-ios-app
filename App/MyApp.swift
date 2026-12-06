import SwiftUI

@main struct MyApp: App {
    
    @State private var router = Navigator()
    
    private let booksViewModel: BooksViewModel
    
    init() {
        let persistence = PersistenceController()
        let repository = BookRepositoryImpl(container: persistence.container)
        let viewModel = BooksViewModel(
            bookRepository: repository
        )
        
        self.booksViewModel = viewModel
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeScreen(viewModel: booksViewModel)
                    .navigationDestination(for: Screen.self) { screen in
                        switch screen {
                        case .detail(let id):
                            //FIXME:  temp book to test navigation
                            let book = Book(
                                id: id,
                                title: "My books awesome title",
                                authors: [
                                    Author(
                                        name: "Author Name 1",
                                        birthYear: 1950,
                                        deathYear: 2000
                                    ),
                                    Author(
                                        name: "Author Name 2",
                                        birthYear: 1950,
                                        deathYear: 2000
                                    ),
                                ],
                                summary: "Lorem ipsum sit dolor amet. Lorem ipsum sit dolor amet.",
                                subjects: ["Subject", "Subject 2"],
                                languages: [ "EN-GR"],
                                downloadCount: 1000
                            )
                            
                            DetailsScreen(book: book)
                        }
                    }
            }.environment(router)
        }
    }
}
