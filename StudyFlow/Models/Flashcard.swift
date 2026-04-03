import Foundation

struct Flashcard: Identifiable, Codable, Equatable {
    var id: UUID
    var question: String
    var answer: String
    var category: String
    var isFavorite: Bool

    init(id: UUID = UUID(), question: String, answer: String, category: String, isFavorite: Bool = false) {
        self.id = id
        self.question = question
        self.answer = answer
        self.category = category
        self.isFavorite = isFavorite
    }
}
