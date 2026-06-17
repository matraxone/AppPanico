import SwiftUI
import UIKit

/// Emergency menu with quick access to breathing, grounding, call and diary.
struct EmergencyView: View {
    @ObservedObject private var appState = AppState.shared

    var body: some View {
        VStack(spacing: 20) {
            Text("Modalità emergenza")
                .font(.title2.weight(.semibold))
                .padding(.top)

            NavigationLink(destination: GuidedBreathingView()) {
                Label("Respirazione guidata (4-4-6)", systemImage: "wind")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.6))
                    .cornerRadius(12)
            }

            NavigationLink(destination: GroundingView()) {
                Label("Grounding 5-4-3-2-1", systemImage: "leaf")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.6))
                    .cornerRadius(12)
            }

            NavigationLink(destination: CalmPhrasesView()) {
                Label("Frasi calmanti", systemImage: "quote.bubble")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.6))
                    .cornerRadius(12)
            }

            Button(role: .destructive) {
                callPhone()
            } label: {
                Label("Chiamami", systemImage: "phone.fill")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.red.opacity(0.9))
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            NavigationLink(destination: DiaryView()) {
                Label("Diario post-attacco", systemImage: "book.closed")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.6))
                    .cornerRadius(12)
            }

            Spacer()

            NavigationLink(destination: SettingsView()) {
                Text("Impostazioni")
                    .font(.footnote)
            }
        }
        .padding()
        .navigationTitle("Emergenza")
    }

    private func callPhone() {
        let cleaned = appState.phoneNumber.filter { "0123456789+".contains($0) }
        guard let url = URL(string: "tel://\(cleaned)") else { return }
        UIApplication.shared.open(url)
    }
}

struct EmergencyView_Previews: PreviewProvider {
    static var previews: some View {
        EmergencyView()
    }
}
