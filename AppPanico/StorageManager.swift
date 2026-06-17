import Foundation

/// Simple local storage using JSON files in the app's Documents directory.
final class StorageManager {
    private let phrasesFile = "calm_phrases.json"
    private let diaryFile = "diary_entries.json"

    private var documentsURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    // MARK: - Phrases
    func loadPhrases() -> [CalmPhrase] {
        let url = documentsURL.appendingPathComponent(phrasesFile)
        guard let data = try? Data(contentsOf: url) else {
            // Return sensible defaults
            return [
                CalmPhrase(text: "Non stai per morire"),
                CalmPhrase(text: "È solo ansia, passerà"),
                CalmPhrase(text: "Concentrati sul respiro"),
                CalmPhrase(text: "Io sono con te")
            ]
        }
        let decoded = (try? JSONDecoder().decode([CalmPhrase].self, from: data))
        return decoded ?? []
    }

    func savePhrases(_ phrases: [CalmPhrase]) {
        let url = documentsURL.appendingPathComponent(phrasesFile)
        if let data = try? JSONEncoder().encode(phrases) {
            try? data.write(to: url, options: [.atomicWrite])
        }
    }

    // MARK: - Diary
    func loadDiary() -> [DiaryEntry] {
        let url = documentsURL.appendingPathComponent(diaryFile)
        guard let data = try? Data(contentsOf: url) else { return [] }
        let decoded = (try? JSONDecoder().decode([DiaryEntry].self, from: data))
        return decoded ?? []
    }

    func saveDiary(_ entries: [DiaryEntry]) {
        let url = documentsURL.appendingPathComponent(diaryFile)
        if let data = try? JSONEncoder().encode(entries) {
            try? data.write(to: url, options: [.atomicWrite])
        }
    }

    func appendDiary(_ entry: DiaryEntry) {
        var all = loadDiary()
        all.insert(entry, at: 0)
        saveDiary(all)
    }
}
