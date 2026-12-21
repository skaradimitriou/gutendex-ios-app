import XCTest
@testable import GutendexIosApp

final class BookMapperTests: XCTestCase {
    
    func given_book_from_remote_when_mapping_then_return_book_domain_model() {
        let bookDto = BookDto(
            id: 1,
            title: "Harry Potter and the Philosopher's Stone",
            authors: [
                AuthorDto(
                    name: "J.K. Rowling",
                    birthYear: 1965,
                    deathYear: nil
                )
            ],
            summaries: [
                "Harry Potter discovers that he is a wizard and begins his journey at Hogwarts."
            ],
            subjects: [
                "Fantasy",
                "Magic",
                "Adventure"
            ],
            languages: ["en"],
            formats: FormatsDto(
                textHtml: "https://example.com/harry-potter-fake-site",
                imageUrl: "https://example.com/harry-potter.jpg"
            ),
            downloadCount: 50000
        )
        
        let expected = Book(
            id: 1,
            title: "Harry Potter and the Philosopher's Stone",
            authors: [
                Author(
                    name: "J.K. Rowling",
                    birthYear: 1965,
                    deathYear: invalidAuthorYear
                )
            ],
            summary: "Harry Potter discovers that he is a wizard and begins his journey at Hogwarts.",
            subjects: [
                "Fantasy",
                "Magic",
                "Adventure"
            ],
            languages: ["en"],
            downloadCount: 50000,
            imageUrl: "https://example.com/harry-potter.jpg",
            openUrl: "https://example.com/harry-potter-fake-site"
        )
        
        
        let result = bookDto.toBook()
        
        XCTAssertEqual(expected.id, result.id)
        XCTAssertEqual(expected.title, result.title)
        XCTAssertEqual(expected.authors, result.authors)
        XCTAssertEqual(expected.subjects, result.subjects)
        XCTAssertEqual(expected.imageUrl, result.imageUrl)
        XCTAssertEqual(expected.openUrl, result.openUrl)
        XCTAssertEqual(expected.downloadCount, result.downloadCount)
    }
}
