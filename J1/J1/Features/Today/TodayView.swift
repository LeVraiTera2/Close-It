import SwiftUI

struct TodayView: View {
    @StateObject var viewModel: TodayViewModel

    var body: some View {
        NavigationView {
            if let debate = viewModel.debate {
                VStack(spacing: 24) {
                    Text(debate.question)
                        .font(.title2)
                        .padding()
                        .multilineTextAlignment(.center)
                    if viewModel.hasVoted {
                        resultsView(debate: debate)
                    } else {
                        HStack(spacing: 20) {
                            voteButton(label: debate.optionA, choice: "A")
                            voteButton(label: debate.optionB, choice: "B")
                        }
                    }
                }
                .padding()
            } else {
                Text("Reviens demain")
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private func voteButton(label: String, choice: String) -> some View {
        Button(action: {
            Task { await viewModel.vote(choice: choice) }
        }) {
            Text(label)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Theme.primary)
                .foregroundColor(.white)
                .cornerRadius(Theme.cornerRadius)
        }
        .disabled(viewModel.hasVoted)
    }

    private func resultsView(debate: Debate) -> some View {
        let total = debate.votesA + debate.votesB
        let pA = PercentageFormatter.percentage(debate.votesA, total: total)
        let pB = PercentageFormatter.percentage(debate.votesB, total: total)
        return VStack(alignment: .leading, spacing: 12) {
            Text("\(viewModel.totalVotes) votes")
            progressBar(text: debate.optionA, percent: pA, color: Theme.primary)
            progressBar(text: debate.optionB, percent: pB, color: Theme.secondary)
        }
    }

    private func progressBar(text: String, percent: Int, color: Color) -> some View {
        VStack(alignment: .leading) {
            Text("\(text) - \(percent)%")
            GeometryReader { geo in
                Capsule().fill(Color.gray.opacity(0.2))
                    .overlay(alignment: .leading) {
                        Capsule().fill(color)
                            .frame(width: geo.size.width * CGFloat(percent) / 100)
                            .animation(.easeOut(duration: 0.5), value: percent)
                    }
            }
            .frame(height: 20)
        }
    }
}
