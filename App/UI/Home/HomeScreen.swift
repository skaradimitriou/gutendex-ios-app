import SwiftUI

struct HomeScreen : View {
    
    @StateObject private var viewModel: BooksViewModel
    
    init(viewModel: BooksViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        
        HomeScreenContent(books: viewModel.books)
            .task {
                await viewModel.loadBooks()
            }
    }
}

internal struct HomeScreenContent: View {
    
    let books : [Book]
    
    init(books: [Book]) {
        self.books = books
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(books) { book in
                    BookCardView(book: book)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.large)
        }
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
                    Image(systemName: "book.closed.fill")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 90, height: 130)
                        .aspectRatio(contentMode: .fill)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    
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
            downloadCount: 1000
        )
    ]
    
    HomeScreenContent(books: books)
}
