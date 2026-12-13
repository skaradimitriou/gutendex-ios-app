enum HomeUiState {
    case loading
    case content(books: [Book])
    case error
}
