import SwiftUI

struct HomeScreen : View {
    
    @State private var viewModel: BooksViewModel
    
    init(viewModel: BooksViewModel) {
        _viewModel = State(wrappedValue: viewModel)
    }
    
    var body: some View {
        HomeScreenContent(state: viewModel.state)
            .task {
                await viewModel.loadBooks()
            }
    }
}



internal struct HomeScreenContent: View {
    
    let state : HomeUiState
    
    init(state : HomeUiState) {
        self.state = state
    }
    
    var body: some View {
        ScrollView {
            switch(state){
            case .loading:
                ShimmerBookListView()
            case .content(let books):
                BookListView(books: books)
            case .error:
                GenericErrorScreen(
                    title: "Something went wrong",
                    description: "Try again later"
                )
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .navigationTitle("Home")
        .navigationBarTitleDisplayMode(.large)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .scrollIndicators(.hidden)
    }
}

#Preview {
    let books = [
        Book(
            id: 123,
            title: "My book title 123",
            authors: [
                Author(
                    name: "Author Name",
                    birthYear: 1950,
                    deathYear: 2000
                )
            ],
            summary: "Lorem ipsum sit dolor amet.",
            subjects: ["Subject"],
            languages: [ "EN-GR"],
            downloadCount: 1000,
            imageUrl: "imageUrl",
            openUrl: "openUrl"
        )
    ]
    
    let state = HomeUiState.content(books: books)
    HomeScreenContent(state: state)
}
