internal enum DetailsUiState: Equatable {
    case loading
    case content(book: Book)
    case error
}
