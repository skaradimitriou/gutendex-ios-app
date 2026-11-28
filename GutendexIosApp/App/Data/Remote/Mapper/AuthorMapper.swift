extension AuthorDto {
    
    func toAuthor() -> Author {
        Author(
            name: name,
            birthYear: birthYear,
            deathYear: deathYear
        )
    }
}
