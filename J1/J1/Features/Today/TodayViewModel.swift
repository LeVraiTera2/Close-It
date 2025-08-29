import Foundation
import Combine

@MainActor
final class TodayViewModel: ObservableObject {
    @Published var debate: Debate?
    @Published var hasVoted = false
    @Published var totalVotes: Int = 0

    private let store: DebateStore
    private var cancellables = Set<AnyCancellable>()

    init(store: DebateStore) {
        self.store = store
        store.activeDebatePublisher()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] debate in
                self?.debate = debate
                self?.totalVotes = (debate?.votesA ?? 0) + (debate?.votesB ?? 0)
                if let id = debate?.id {
                    Task { self?.hasVoted = await store.hasVoted(debateId: id) }
                }
            }
            .store(in: &cancellables)
    }

    func vote(choice: String) async {
        guard let debate = debate else { return }
        do {
            try await store.castVote(debateId: debate.id, choice: choice)
            hasVoted = true
            let total = debate.votesA + debate.votesB + 1
            totalVotes = total
        } catch {
            print("Vote error: \(error)")
        }
    }
}
