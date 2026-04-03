import Foundation

final class DataManager {
    static let shared = DataManager()

    private enum Keys {
        static let user = "studyflow.user"
        static let flashcards = "studyflow.flashcards"
        static let progress = "studyflow.progress"
    }

    private let defaults = UserDefaults.standard

    private init() {}

    func saveUser(_ user: User) {
        encodeAndStore(user, for: Keys.user)
    }

    func loadUser() -> User {
        load(User.self, for: Keys.user) ?? User(username: "", isLoggedIn: false)
    }

    func saveFlashcards(_ flashcards: [Flashcard]) {
        encodeAndStore(flashcards, for: Keys.flashcards)
    }

    func loadFlashcards() -> [Flashcard] {
        if let cards = load([Flashcard].self, for: Keys.flashcards), !cards.isEmpty {
            return cards
        }
        return [
            Flashcard(question: "What is MVVM?", answer: "Model-View-ViewModel architecture pattern", category: "iOS"),
            Flashcard(question: "What does @Published do?", answer: "Notifies SwiftUI views about state changes", category: "SwiftUI")
        ]
    }

    func saveProgress(_ progress: ProgressStats) {
        encodeAndStore(progress, for: Keys.progress)
    }

    func loadProgress() -> ProgressStats {
        load(ProgressStats.self, for: Keys.progress) ?? .empty
    }

    private func encodeAndStore<T: Codable>(_ value: T, for key: String) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        defaults.set(data, forKey: key)
    }

    private func load<T: Codable>(_ type: T.Type, for key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }
}
