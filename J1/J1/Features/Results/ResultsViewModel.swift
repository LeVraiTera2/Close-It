import Foundation

final class ResultsViewModel: ObservableObject {
    let debate: Debate
    init(debate: Debate) { self.debate = debate }

    var total: Int { debate.votesA + debate.votesB }
    var percentA: Int { PercentageFormatter.percentage(debate.votesA, total: total) }
    var percentB: Int { PercentageFormatter.percentage(debate.votesB, total: total) }
    var winner: String {
        if percentA == percentB { return "Égalité" }
        return percentA > percentB ? debate.optionA : debate.optionB
    }

    func shareText() -> String {
        "Verdict J1 : \"\(debate.question)\" — \(debate.optionA) \(percentA)% | \(debate.optionB) \(percentB)%. À demain !"
    }
}
