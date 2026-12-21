import XCTest
@testable import GutendexIosApp

final class AuthorMapperTests: XCTestCase {
    
    func given_author_from_remote_when_mapping_then_return_mapped_domain_author_model() {
        let authorDto = AuthorDto(
            name: "J.K. Rowling",
            birthYear: 1910,
            deathYear: 1965
        )
        
        let result = authorDto.toAuthor()
        
        XCTAssertEqual(authorDto.name, result.name)
        XCTAssertEqual(authorDto.birthYear, result.birthYear)
        XCTAssertEqual(authorDto.deathYear, result.deathYear)
    }
    
    func given_author_from_remote_with_no_dates_when_mapping_then_return_mapped_domain_author_model() {
        let authorDto = AuthorDto(
            name: "J.K. Rowling",
            birthYear: nil,
            deathYear: nil
        )
        
        let result = authorDto.toAuthor()
        
        XCTAssertEqual(authorDto.name, result.name)
        XCTAssertEqual(invalidAuthorYear, result.birthYear)
        XCTAssertEqual(invalidAuthorYear, result.deathYear)
    }
}
