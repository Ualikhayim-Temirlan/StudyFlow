import Foundation

final class FlashcardsViewModel: ObservableObject {
    @Published private(set) var flashcards: [Flashcard]

    private let dataManager: DataManager

    init(dataManager: DataManager = .shared) {
        self.dataManager = dataManager
        self.flashcards = dataManager.loadFlashcards()
    }

    func addCard(question: String, answer: String, category: String) {
        let newCard = Flashcard(question: question, answer: answer, category: category)
        flashcards.insert(newCard, at: 0)
        persist()
    }

    func updateCard(_ updated: Flashcard) {
        guard let idx = flashcards.firstIndex(where: { $0.id == updated.id }) else { return }
        flashcards[idx] = updated
        persist()
    }

    func deleteCards(at offsets: IndexSet) {
        flashcards.remove(atOffsets: offsets)
        persist()
    }

    func deleteCard(id: UUID) {
        flashcards.removeAll { $0.id == id }
        persist()
    }

    func toggleFavorite(for card: Flashcard) {
        guard let idx = flashcards.firstIndex(where: { $0.id == card.id }) else { return }
        flashcards[idx].isFavorite.toggle()
        persist()
    }

    var favoriteCards: [Flashcard] {
        flashcards.filter(\.isFavorite)
    }

    private func persist() {
        dataManager.saveFlashcards(flashcards)
    }
}
