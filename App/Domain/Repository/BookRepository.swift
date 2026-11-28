protocol BookRepository {
    func getBooks() async throws -> [Book]
}
