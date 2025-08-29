import Foundation
import Combine

#if canImport(FirebaseCore)
import FirebaseCore
import FirebaseAuth
import FirebaseFirestore

/// Firebase backed store. Only compiled when Firebase frameworks are available.
final class FirebaseDebateStore: DebateStore {
    private let db = Firestore.firestore()
    private let subject = CurrentValueSubject<Debate?, Never>(nil)
    private var listener: ListenerRegistration?

    init() {
        FirebaseApp.configure()
        Auth.auth().signInAnonymously(completion: nil)
        listenActiveDebate()
    }

    private func listenActiveDebate() {
        listener = db.collection("Debates").whereField("isActive", isEqualTo: true)
            .addSnapshotListener { [weak self] snapshot, _ in
                guard let data = snapshot?.documents.first?.data() else {
                    self?.subject.send(nil); return
                }
                if let debate = try? Firestore.Decoder().decode(Debate.self, from: data) {
                    self?.subject.send(debate)
                }
            }
    }

    func activeDebatePublisher() -> AnyPublisher<Debate?, Never> {
        subject.eraseToAnyPublisher()
    }

    func castVote(debateId: String, choice: String) async throws {
        guard let user = Auth.auth().currentUser else { throw DebateStoreError.debateNotFound }
        let voteRef = db.collection("UserVotes").document("\(user.uid)_\(debateId)")
        let debateRef = db.collection("Debates").document(debateId)
        try await db.runTransaction { transaction, _ in
            if let _ = try? transaction.getDocument(voteRef) {
                throw DebateStoreError.alreadyVoted
            }
            let field = choice == "A" ? "votesA" : "votesB"
            transaction.updateData([field: FieldValue.increment(Int64(1))], forDocument: debateRef)
            try transaction.setData([
                "userId": user.uid,
                "debateId": debateId,
                "choice": choice,
                "createdAt": Timestamp(date: Date())
            ], forDocument: voteRef)
            return nil
        }
    }

    func hasVoted(debateId: String) async -> Bool {
        guard let user = Auth.auth().currentUser else { return false }
        let doc = try? await db.collection("UserVotes").document("\(user.uid)_\(debateId)").getDocument()
        return doc?.exists ?? false
    }

    func allDebates() async throws -> [Debate] {
        let snap = try await db.collection("Debates").getDocuments()
        return snap.documents.compactMap { try? $0.data(as: Debate.self) }
    }
}

#else

/// Dummy implementation used when Firebase is not linked.
final class FirebaseDebateStore: DebateStore {
    func activeDebatePublisher() -> AnyPublisher<Debate?, Never> { Just(nil).eraseToAnyPublisher() }
    func castVote(debateId: String, choice: String) async throws { throw DebateStoreError.debateNotFound }
    func hasVoted(debateId: String) async -> Bool { false }
    func allDebates() async throws -> [Debate] { [] }
}

#endif
