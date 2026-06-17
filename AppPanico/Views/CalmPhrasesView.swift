import SwiftUI

/// List of calming phrases with ability to add custom ones.
struct CalmPhrasesView: View {
    @ObservedObject private var appState = AppState.shared
    @State private var phrases: [CalmPhrase] = []
    @State private var newPhrase = ""

    var body: some View {
        VStack {
            List {
                ForEach(phrases) { p in
                    Text(p.text)
                }
                .onDelete(perform: delete)
            }

            HStack {
                TextField("Aggiungi frase personalizzata", text: $newPhrase)
                    .textFieldStyle(.roundedBorder)
                Button("Aggiungi") {
                    addPhrase()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("Frasi calmanti")
        .onAppear { phrases = appState.storage.loadPhrases() }
    }

    private func addPhrase() {
        let trimmed = newPhrase.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let p = CalmPhrase(text: trimmed)
        phrases.append(p)
        appState.storage.savePhrases(phrases)
        newPhrase = ""
    }

    private func delete(at offsets: IndexSet) {
        phrases.remove(atOffsets: offsets)
        appState.storage.savePhrases(phrases)
    }
}

struct CalmPhrasesView_Previews: PreviewProvider {
    static var previews: some View {
        CalmPhrasesView()
    }
}
