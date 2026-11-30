import Foundation

struct Author: Identifiable {
    let id = UUID()
    let name: String
    let birthYear: Int
    let deathYear: Int
}
