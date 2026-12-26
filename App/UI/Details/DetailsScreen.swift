import SwiftUI

struct DetailsScreen : View {
    
    @State private var viewModel: DetailsViewModel
    private let bookId: Int
    
    init(viewModel: DetailsViewModel, bookId: Int) {
        _viewModel = State(wrappedValue: viewModel)
        self.bookId = bookId
    }
    
    var body: some View {
        DetailsScreenContent(state: viewModel.state)
            .task {
                await viewModel.getBookById(id: bookId)
            }
    }
}

internal struct DetailsScreenContent : View {
    
    @Environment(\.openURL) private var openURL
    
    let state : DetailsUiState
    
    init(state: DetailsUiState) {
        self.state = state
    }
    
    var body: some View {
        ScrollView {
            switch(state){
            case .loading:
                DetailsShimmerLoading()
            case .content(let book):
                BookDetailsScreen(book: book)
            case .error:
                GenericErrorScreen(
                    title: "Something went wrong",
                    description: "Try again later"
                )
            }
        }
        .safeAreaInset(edge: .bottom) {
            if case .content(let book) = state, let url = URL(string: book.openUrl) {
                Button {
                    openURL(url)
                } label: {
                    Text("Read more online")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(.regularMaterial)
            }
        }
        .background(Color(.systemBackground))
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.large)
        .scrollIndicators(.hidden)
    }
}

internal struct BookDetailsScreen : View {
    
    private let book : Book
    
    init(book: Book) {
        self.book = book
    }
    
    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            BookImageSection(imageUrl: book.imageUrl)
            BookMainDetails(
                bookTitle: book.title,
                authors: book.authors
            )
            ExpandableSubjects(subjects: book.subjects)
            Summary(summary: book.summary)
        }
    }
}

internal struct BookImageSection : View {
    
    private let imageUrl: String
    
    init(imageUrl: String) {
        self.imageUrl = imageUrl
    }
    
    var body: some View {
        VStack(alignment: .center) {
            HStack {
                BookCoverImage(url: URL(string: imageUrl))
                    .frame(width: 130, height: 200)
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(16)
        .background(Color(.darkGray))
    }
}

internal struct BookMainDetails : View {
    
    let bookTitle: String
    let authors: [Author]
    
    init(bookTitle: String, authors: [Author]) {
        self.bookTitle = bookTitle
        self.authors = authors
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(bookTitle)
                .font(.title2)
                .bold()
                .foregroundStyle(.primary)
            
            VStack(alignment: .leading) {
                ForEach(authors, id: \.id) { author in
                    HStack {
                        Image("PlaceholderImage")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 32, height: 32)
                            .aspectRatio(contentMode: .fill)
                            .clipShape(Circle())
                        
                        Text(author.name)
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                    }
                }
            }
            
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
    }
}

internal struct ExpandableSubjects: View {
    let subjects: [String]
    
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Text("Subjects")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(.primary)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.down")
                        .foregroundStyle(.secondary)
                        .rotationEffect(
                            .degrees(isExpanded ? 180 : 0)
                        )
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            
            if isExpanded {
                Divider()
                ForEach(subjects, id: \.self) { subject in
                    Text(subject)
                        .frame(
                            maxWidth: .infinity,
                            alignment: .leading
                        )
                        .padding(2)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding()
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray, lineWidth: 1)
        }
        .padding()
    }
}


internal struct Summary : View {
    
    let summary: String
    
    init(summary: String) {
        self.summary = summary
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Summary")
                .font(.title3)
                .bold()
                .foregroundStyle(.primary)
            
            Text(summary)
                .font(.default)
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
    }
}

#Preview {
    let book = Book(
        id: 123,
        title: "My book title 123",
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
        downloadCount: 1000,
        imageUrl: "imageUrl",
        openUrl: "openUrl"
    )
    
    let contentState = DetailsUiState.content(book: book)
    DetailsScreenContent(state: contentState)
}
