import SwiftUI

@main
struct J1App: App {
    @StateObject private var router = AppRouter()
    private let store: DebateStore
    @AppStorage("isDarkMode") private var isDark = false

    init() {
        if Bundle.main.url(forResource: "GoogleService-Info", withExtension: "plist") != nil {
            #if canImport(FirebaseCore)
            store = FirebaseDebateStore()
            #else
            store = MockDebateStore()
            #endif
        } else {
            store = MockDebateStore()
        }
    }

    var body: some Scene {
        WindowGroup {
            if router.showOnboarding {
                OnboardingView().environmentObject(router)
            } else {
                TabView {
                    TodayView(viewModel: TodayViewModel(store: store))
                        .tabItem { Label("Aujourd'hui", systemImage: "checkmark.circle") }
                    ArchiveView(viewModel: ArchiveViewModel(store: store))
                        .tabItem { Label("Archive", systemImage: "clock") }
                    SettingsView()
                        .tabItem { Label("Réglages", systemImage: "gear") }
                }
            }
        }
        .preferredColorScheme(isDark ? .dark : .light)
    }
}
