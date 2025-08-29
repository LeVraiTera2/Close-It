import Foundation
import Combine

/// Local JSON backed store with UserDefaults anti double vote.
final class MockDebateStore: DebateStore {
    private var debates: [Debate] = []
    private let subject = CurrentValueSubject<Debate?, Never>(nil)
    private let defaults = UserDefaults.standard

    init() {
        loadDebates()
        subject.send(activeDebate())
    }

    private func loadDebates() {
        guard let url = Bundle.main.url(forResource: "Mock/debates", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return }
        let decoder = JSONDecoder()
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        decoder.dateDecodingStrategy = .formatted(formatter)
        if let decoded = try? decoder.decode([Debate].self, from: data) {
            debates = decoded
        }
    }

    private func activeDebate() -> Debate? {
        let today = ParisClock.today()
        return debates.first { debate in
            if let date = debate.date {
                return Calendar.current.isDate(date, inSameDayAs: today)
            }
            return false
        }
    }

    func activeDebatePublisher() -> AnyPublisher<Debate?, Never> {
        subject.eraseToAnyPublisher()
    }

    func castVote(debateId: String, choice: String) async throws {
        guard let index = debates.firstIndex(where: { $0.id == debateId }) else {
            throw DebateStoreError.debateNotFound
        }
        if await hasVoted(debateId: debateId) {
            throw DebateStoreError.alreadyVoted
        }
        if choice == "A" { debates[index].votesA += 1 } else { debates[index].votesB += 1 }
        defaults.set(true, forKey: "voted_\(debateId)")
        subject.send(debates[index])
    }

    func hasVoted(debateId: String) async -> Bool {
        defaults.bool(forKey: "voted_\(debateId)")
    }

    func allDebates() async throws -> [Debate] {
        debates
    }
}
