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
                ProgressView("Loading books")
            case .content(let books):
                LazyVStack(spacing: 16) {
                    ForEach(books) { book in
                        BookCardView(book: book)
                    }
                }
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
    }
}

internal struct BookCardView: View {
    
    @Environment(Navigator.self) private var navigator
    let book: Book
    
    var body: some View {
        Button {
            navigator.navigateToScreen(
                screen: Screen.detail(id: book.id)
            )
        } label: {
            VStack(alignment: .leading) {
                HStack(alignment: .top) {
                    BookCoverImage(url: URL(string: book.imageUrl))
                        .frame(width: 90, height: 130)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(book.title)
                            .font(.title2)
                            .bold()
                            .foregroundStyle(.primary)
                        
                        Text(book.authors.first?.name ?? "")
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                    }
                    
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }.buttonStyle(.plain)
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
