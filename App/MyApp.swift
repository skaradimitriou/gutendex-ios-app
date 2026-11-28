import SwiftUI

@main struct MyApp: App {
    
    private let booksViewModel: BooksViewModel

        init() {
            let repository = BookRepositoryImpl()
            let viewModel = BooksViewModel(
                bookRepository: repository
            )

            self.booksViewModel = viewModel
        }
    
    var body: some Scene {
        WindowGroup {
            HomeScreen(viewModel: booksViewModel)
        }
    }
}
