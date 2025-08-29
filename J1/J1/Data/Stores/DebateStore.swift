import Foundation
import Combine

/// Abstraction for debate data sources.
protocol DebateStore {
    /// Publishes the currently active debate.
    func activeDebatePublisher() -> AnyPublisher<Debate?, Never>

    /// Casts a vote for the given debate and choice.
    func castVote(debateId: String, choice: String) async throws

    /// Whether the current user/device has voted for this debate.
    func hasVoted(debateId: String) async -> Bool

    /// Returns all debates for archive listing.
    func allDebates() async throws -> [Debate]
}

/// Possible errors from the stores.
enum DebateStoreError: Error {
    case alreadyVoted
    case debateNotFound
}
