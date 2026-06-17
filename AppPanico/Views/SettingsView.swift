import SwiftUI
import UIKit

/// Settings: editable phone number and quick test call.
struct SettingsView: View {
    @ObservedObject private var appState = AppState.shared
    @State private var phone: String = ""

    var body: some View {
        Form {
            Section(header: Text("Numero di emergenza")) {
                TextField("Numero", text: $phone)
                    .keyboardType(.phonePad)
                Button("Salva") {
                    appState.phoneNumber = phone
                }
            }

            Section {
                Button("Prova chiamata") {
                    callPhone()
                }
            }
        }
        .navigationTitle("Impostazioni")
        .onAppear { phone = appState.phoneNumber }
    }

    private func callPhone() {
        let cleaned = phone.filter { "0123456789+".contains($0) }
        guard let url = URL(string: "tel://\(cleaned)") else { return }
        UIApplication.shared.open(url)
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
