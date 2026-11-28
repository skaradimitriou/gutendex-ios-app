extension BookDto {
    
    func toBook() -> Book {
        Book (
            id: id,
            title: title,
            authors: authors.map { $0.toAuthor() },
            summary: summaries.joined(separator: ", "),
            subjects: subjects,
            languages: languages,
            downloadCount: downloadCount
        )
    }
}
