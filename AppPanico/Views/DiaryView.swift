import SwiftUI

/// Simple post-attack diary to record feelings and triggers.
struct DiaryView: View {
    @ObservedObject private var appState = AppState.shared

    @State private var feeling = ""
    @State private var trigger = ""
    @State private var helped = ""
    @State private var saved = false

    var body: some View {
        VStack(spacing: 16) {
            Form {
                Section(header: Text("Come ti senti ora?")) {
                    TextEditor(text: $feeling)
                        .frame(height: 80)
                }

                Section(header: Text("Cosa pensi abbia scatenato l'attacco?")) {
                    TextEditor(text: $trigger)
                        .frame(height: 80)
                }

                Section(header: Text("Cosa ti ha aiutata?")) {
                    TextEditor(text: $helped)
                        .frame(height: 80)
                }
            }

            Button("Salva diario") {
                let entry = DiaryEntry(feeling: feeling, trigger: trigger, helped: helped)
                appState.storage.appendDiary(entry)
                saved = true
                feeling = ""; trigger = ""; helped = ""
            }
            .buttonStyle(.borderedProminent)
            .padding()

            if saved {
                Text("Diario salvato localmente.")
                    .font(.footnote)
                    .foregroundColor(.green)
            }

            Spacer()
        }
        .navigationTitle("Diario")
    }
}

struct DiaryView_Previews: PreviewProvider {
    static var previews: some View {
        DiaryView()
    }
}
