import XCTest
@testable import J1

final class DebateStoreMockTests: XCTestCase {
    func testDoubleVoteThrows() async throws {
        let store = MockDebateStore()
        guard let debate = try await store.allDebates().first else {
            XCTFail("No debate"); return
        }
        try await store.castVote(debateId: debate.id, choice: "A")
        do {
            try await store.castVote(debateId: debate.id, choice: "A")
            XCTFail("Should throw")
        } catch {
            // expected
        }
    }
}
