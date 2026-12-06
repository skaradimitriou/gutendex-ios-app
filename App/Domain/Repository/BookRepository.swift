protocol BookRepository {
    func getCachedBooks() async throws -> [Book]
    func refreshBooks() async throws -> [Book]
}
