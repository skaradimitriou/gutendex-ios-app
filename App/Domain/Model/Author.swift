import Foundation

let invalidAuthorYear = -1

struct Author: Identifiable, Equatable {
    
    let id: UUID
    let name: String
    let birthYear: Int
    let deathYear: Int
    
    init(
        id: UUID = UUID(),
        name: String,
        birthYear: Int,
        deathYear: Int
    ) {
        self.id = id
        self.name = name
        self.birthYear = birthYear
        self.deathYear = deathYear
    }
}
