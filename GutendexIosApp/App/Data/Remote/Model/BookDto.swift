struct BookDto : Decodable {
    
    let id: Int
    let title: String
    let authors: [AuthorDto]
    let summaries: [String]
    let subjects: [String]
    let languages: [String]
    let downloadCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case authors
        case summaries
        case subjects
        case languages
        case downloadCount = "download_count"
    }
}
