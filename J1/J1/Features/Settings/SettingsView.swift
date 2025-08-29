import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDark = false

    var body: some View {
        NavigationView {
            Form {
                Toggle("Mode sombre", isOn: $isDark)
                Section(header: Text("À propos")) {
                    Text("J1 – débat quotidien")
                }
                Section {
                    Button("Réinitialiser votes (mock)", role: .destructive) {
                        resetVotes()
                    }
                }
            }
            .navigationTitle("Réglages")
        }
    }

    private func resetVotes() {
        let defaults = UserDefaults.standard
        for key in defaults.dictionaryRepresentation().keys where key.hasPrefix("voted_") {
            defaults.removeObject(forKey: key)
        }
    }
}
