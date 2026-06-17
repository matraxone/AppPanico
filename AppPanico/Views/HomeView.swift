import SwiftUI

/// Calm home screen with large emergency button.
struct HomeView: View {
    @ObservedObject private var appState = AppState.shared

    var body: some View {
        ZStack {
            // Soft pastel gradient background
            LinearGradient(colors: [Color(red: 0.98, green: 0.96, blue: 0.98), Color(red: 0.93, green: 0.97, blue: 0.96)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Text("Respira, sei al sicuro")
                    .font(.largeTitle.weight(.semibold))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer()

                NavigationLink(destination: EmergencyView()) {
                    Text("Ho un attacco di panico")
                        .font(.title2.weight(.bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.pink.opacity(0.85))
                        .cornerRadius(16)
                        .padding(.horizontal)
                }

                NavigationLink(destination: CalmPhrasesView()) {
                    Text("Frasi calmanti")
                        .foregroundColor(.primary)
                        .padding(.vertical, 8)
                }

                Spacer()

                // Small informational note
                Text("Questa app può aiutarti a calmarti, ma non sostituisce il supporto di un professionista.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .padding(.bottom, 8)
            }
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
