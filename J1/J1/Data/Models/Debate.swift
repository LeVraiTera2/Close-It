import Foundation

/// Represents a debate question with two options and vote counts.
struct Debate: Identifiable, Codable, Equatable {
    let id: String
    var question: String
    var optionA: String
    var optionB: String
    var votesA: Int
    var votesB: Int
    var date: Date?
    var isActive: Bool?
    var slug: String
}
