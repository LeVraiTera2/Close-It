import Foundation

/// Tracks a user's vote for a debate.
struct UserVote: Codable {
    let debateId: String
    let userIdOrDeviceId: String
    let choice: String // "A" or "B"
    let createdAt: Date
}
