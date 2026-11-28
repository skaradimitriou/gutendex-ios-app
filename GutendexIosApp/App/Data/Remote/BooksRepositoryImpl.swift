final class BookRepositoryImpl: BookRepository {
    
    func getBooks() -> [Book] {
        let placeholderBooks = [
            Book(
                id: 123,
                title: "My book title",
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
            ),
            Book(
                id: 234,
                title: "My book title",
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
            ),
            Book(
                id: 345,
                title: "My book title",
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
        
        return placeholderBooks
    }
}
