struct Book : Identifiable, Equatable {
    
    let id: Int
    let title: String
    let authors: [Author]
    let summary: String
    let subjects: [String]
    let languages: [String]
    let downloadCount: Int
    let imageUrl: String
    let openUrl: String
}
