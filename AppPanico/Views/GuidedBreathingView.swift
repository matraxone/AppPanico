import SwiftUI

/// Guided breathing 4-4-6 with simple expanding/retracting circle and text prompts.
struct GuidedBreathingView: View {
    @State private var phaseIndex = 0 // 0: inspire, 1: hold, 2: exhale
    @State private var isRunning = false
    @State private var scale: CGFloat = 0.8
    @State private var task: Task<Void, Never>? = nil

    private let phases: [(text: String, seconds: Int)] = [
        ("Inspira", 4),
        ("Trattieni", 4),
        ("Espira", 6)
    ]

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text(phases[phaseIndex].text)
                .font(.largeTitle.weight(.semibold))

            ZStack {
                Circle()
                    .fill(LinearGradient(colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 200, height: 200)
                    .scaleEffect(scale)
                    .animation(.easeInOut(duration: Double(phases[phaseIndex].seconds)), value: scale)

                Circle()
                    .stroke(Color.white.opacity(0.6), lineWidth: 2)
                    .frame(width: 220, height: 220)
            }

            HStack(spacing: 16) {
                Button(isRunning ? "Ferma" : "Avvia") {
                    if isRunning { stop() } else { start() }
                }
                .buttonStyle(.borderedProminent)

                Button("Ricomincia") {
                    stop()
                    phaseIndex = 0
                    start()
                }
                .buttonStyle(.bordered)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Respirazione guidata")
        .onDisappear { stop() }
    }

    private func start() {
        guard !isRunning else { return }
        isRunning = true

        task = Task {
            while !Task.isCancelled {
                // animate scale for current phase
                withAnimation(.easeInOut(duration: Double(phases[phaseIndex].seconds))) {
                    switch phaseIndex {
                    case 0: scale = 1.2
                    case 1: scale = 1.0
                    default: scale = 0.8
                    }
                }

                try? await Task.sleep(nanoseconds: UInt64(phases[phaseIndex].seconds) * 1_000_000_000)

                phaseIndex = (phaseIndex + 1) % phases.count
            }
        }
    }

    private func stop() {
        isRunning = false
        task?.cancel()
        task = nil
        scale = 0.8
    }
}

struct GuidedBreathingView_Previews: PreviewProvider {
    static var previews: some View {
        GuidedBreathingView()
    }
}
