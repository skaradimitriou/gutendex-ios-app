extension AuthorDto {
    
    func toAuthor() -> Author {
        Author(
            name: name,
            birthYear: birthYear ?? -1,
            deathYear: deathYear ?? -1
        )
    }
}
