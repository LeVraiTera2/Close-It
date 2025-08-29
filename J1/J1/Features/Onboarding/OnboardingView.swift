import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var router: AppRouter
    @State private var page = 0
    private let texts = [
        "Un débat par jour",
        "Vote A/B, % en direct",
        "À minuit, on tranche"
    ]
    var body: some View {
        VStack {
            TabView(selection: $page) {
                ForEach(0..<texts.count, id: \.self) { i in
                    Text(texts[i])
                        .font(.title)
                        .padding()
                        .tag(i)
                }
            }
            .tabViewStyle(PageTabViewStyle())
            Button("Commencer") {
                router.completeOnboarding()
            }
            .padding()
            .background(Theme.primary)
            .foregroundColor(.white)
            .cornerRadius(Theme.cornerRadius)
            .padding()
        }
    }
}
