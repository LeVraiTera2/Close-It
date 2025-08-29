import SwiftUI

struct ArchiveView: View {
    @StateObject var viewModel: ArchiveViewModel

    var body: some View {
        NavigationView {
            List(viewModel.debates) { debate in
                NavigationLink(destination: ResultsView(viewModel: ResultsViewModel(debate: debate))) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(debate.question)
                            Text("\(PercentageFormatter.percentage(debate.votesA, total: debate.votesA + debate.votesB))% vs \(PercentageFormatter.percentage(debate.votesB, total: debate.votesA + debate.votesB))%")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Archives")
        }
    }
}
