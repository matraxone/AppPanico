import SwiftUI

/// Grounding 5-4-3-2-1 interactive helper.
struct GroundingView: View {
    @State private var seen = Array(repeating: "", count: 5)
    @State private var touch = Array(repeating: "", count: 4)
    @State private var hear = Array(repeating: "", count: 3)
    @State private var smell = Array(repeating: "", count: 2)
    @State private var taste = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Group {
                    Text("Grounding 5-4-3-2-1")
                        .font(.title2.weight(.semibold))

                    Text("Segui i passi: scrivi o pronuncia le risposte ad ogni sezione.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                SectionView(title: "5 cose che vedi", placeholders: seen, bindings: $seen)

                SectionView(title: "4 cose che senti con il tatto", placeholders: touch, bindings: $touch)

                SectionView(title: "3 cose che senti con l'udito", placeholders: hear, bindings: $hear)

                SectionView(title: "2 cose che puoi annusare", placeholders: smell, bindings: $smell)

                VStack(alignment: .leading) {
                    Text("1 cosa che puoi gustare")
                        .font(.headline)
                    TextField("Es. un sorso d'acqua", text: $taste)
                        .textFieldStyle(.roundedBorder)
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Grounding")
    }
}

struct SectionView: View {
    let title: String
    var placeholders: [String]
    @Binding var bindings: [String]

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.headline)
            ForEach(bindings.indices, id: \.self) { idx in
                TextField("\(title) #\(idx+1)", text: $bindings[idx])
                    .textFieldStyle(.roundedBorder)
            }
        }
    }
}

struct GroundingView_Previews: PreviewProvider {
    static var previews: some View {
        GroundingView()
    }
}
