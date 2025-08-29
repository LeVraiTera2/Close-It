import Foundation
import Combine

/// Handles high level navigation like onboarding.
final class AppRouter: ObservableObject {
    @Published var showOnboarding: Bool
    init() {
        showOnboarding = !UserDefaults.standard.bool(forKey: "hasOnboarded")
    }
    func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "hasOnboarded")
        showOnboarding = false
    }
}
