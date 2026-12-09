struct FormatsDto : Decodable {
    let textHtml : String
    let imageUrl: String
    
    enum CodingKeys: String, CodingKey {
        case textHtml = "text/html"
        case imageUrl = "image/jpeg"
    }
}
