import SwiftUI

struct ResultsView: View {
    @StateObject var viewModel: ResultsViewModel
    @State private var showShare = false

    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.debate.question)
                .font(.title2)
                .multilineTextAlignment(.center)
                .padding()
            Text("Gagnant : \(viewModel.winner)")
            bar(text: viewModel.debate.optionA, percent: viewModel.percentA, color: Theme.primary)
            bar(text: viewModel.debate.optionB, percent: viewModel.percentB, color: Theme.secondary)
            Button("Partager le verdict") { showShare = true }
                .padding()
                .background(Theme.primary)
                .foregroundColor(.white)
                .cornerRadius(Theme.cornerRadius)
        }
        .padding()
        .sheet(isPresented: $showShare) {
            ShareSheet(items: [viewModel.shareText()])
        }
    }

    func bar(text: String, percent: Int, color: Color) -> some View {
        VStack(alignment: .leading) {
            Text("\(text) - \(percent)%")
            GeometryReader { geo in
                Capsule().fill(Color.gray.opacity(0.2))
                    .overlay(alignment: .leading) {
                        Capsule().fill(color)
                            .frame(width: geo.size.width * CGFloat(percent) / 100)
                    }
            }.frame(height: 20)
        }
    }
}
