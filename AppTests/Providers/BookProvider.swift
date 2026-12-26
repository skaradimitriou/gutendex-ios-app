@testable import GutendexIosApp

func getDummyBook(id: Int) -> Book {
    return Book(
        id: id,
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
}
