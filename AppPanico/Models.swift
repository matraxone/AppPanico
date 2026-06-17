import Foundation

/// A calm phrase (built-in or user added)
struct CalmPhrase: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var text: String
}

/// Diary entry saved after an episode
struct DiaryEntry: Identifiable, Codable {
    var id: UUID = UUID()
    var date: Date = Date()
    var feeling: String
    var trigger: String
    var helped: String
}
