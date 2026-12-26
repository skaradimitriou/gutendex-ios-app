enum HomeUiState: Equatable {
    case loading
    case content(books: [Book])
    case error
}
