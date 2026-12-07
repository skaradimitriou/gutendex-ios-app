import SwiftUI

@main struct MyApp: App {
    
    @State private var router = Navigator()
    
    private let booksViewModel: BooksViewModel
    private let detailsViewModel: DetailsViewModel
    
    init() {
        let persistence = PersistenceController()
        let repository = BookRepositoryImpl(container: persistence.container)
        let viewModel = BooksViewModel(
            bookRepository: repository
        )
        
        let detailsViewModel = DetailsViewModel(
            bookRepository: repository
        )
        
        self.booksViewModel = viewModel
        self.detailsViewModel = detailsViewModel
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeScreen(viewModel: booksViewModel)
                    .navigationDestination(for: Screen.self) { screen in
                        switch screen {
                        case .detail(let id):
                            DetailsScreen(viewModel: detailsViewModel, bookId: id)
                        }
                    }
            }.environment(router)
        }
    }
}
