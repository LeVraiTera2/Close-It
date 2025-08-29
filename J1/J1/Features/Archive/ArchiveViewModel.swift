import Foundation

@MainActor
final class ArchiveViewModel: ObservableObject {
    @Published var debates: [Debate] = []
    private let store: DebateStore

    init(store: DebateStore) {
        self.store = store
        Task { await load() }
    }

    func load() async {
        if let list = try? await store.allDebates() {
            debates = list.sorted { ($0.date ?? Date.distantPast) > ($1.date ?? Date.distantPast) }
        }
    }
}
