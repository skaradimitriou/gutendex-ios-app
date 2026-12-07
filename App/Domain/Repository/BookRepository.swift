protocol BookRepository {
    func getCachedBooks() async throws -> [Book]
    func refreshBooks() async throws -> [Book]
    func getBookById(id: Int) async throws -> Book?
}
