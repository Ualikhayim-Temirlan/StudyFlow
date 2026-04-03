import SwiftUI

struct FlashcardEditorView: View {
    enum Mode {
        case create
        case edit(Flashcard)
    }

    let mode: Mode
    let onSave: (Flashcard) -> Void

    @Environment(\.dismiss) private var dismiss

    @State private var question: String
    @State private var answer: String
    @State private var category: String
    @State private var isFavorite: Bool

    init(mode: Mode, onSave: @escaping (Flashcard) -> Void) {
        self.mode = mode
        self.onSave = onSave

        switch mode {
        case .create:
            _question = State(initialValue: "")
            _answer = State(initialValue: "")
            _category = State(initialValue: "")
            _isFavorite = State(initialValue: false)
        case .edit(let card):
            _question = State(initialValue: card.question)
            _answer = State(initialValue: card.answer)
            _category = State(initialValue: card.category)
            _isFavorite = State(initialValue: card.isFavorite)
        }
    }

    var body: some View {
        Form {
            Section("Содержимое") {
                TextField("Вопрос", text: $question, axis: .vertical)
                    .lineLimit(2...5)
                TextField("Ответ", text: $answer, axis: .vertical)
                    .lineLimit(2...5)
                TextField("Категория", text: $category)
                Toggle("Избранное", isOn: $isFavorite)
            }
        }
        .navigationTitle(modeTitle)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Отмена") { dismiss() }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Сохранить") {
                    onSave(buildFlashcard())
                    dismiss()
                }
                .disabled(!isFormValid)
            }
        }
    }

    private var modeTitle: String {
        switch mode {
        case .create: return "Новая карточка"
        case .edit: return "Редактирование"
        }
    }

    private var isFormValid: Bool {
        !question.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !answer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !category.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func buildFlashcard() -> Flashcard {
        switch mode {
        case .create:
            return Flashcard(
                question: question.trimmingCharacters(in: .whitespacesAndNewlines),
                answer: answer.trimmingCharacters(in: .whitespacesAndNewlines),
                category: category.trimmingCharacters(in: .whitespacesAndNewlines),
                isFavorite: isFavorite
            )
        case .edit(let card):
            return Flashcard(
                id: card.id,
                question: question.trimmingCharacters(in: .whitespacesAndNewlines),
                answer: answer.trimmingCharacters(in: .whitespacesAndNewlines),
                category: category.trimmingCharacters(in: .whitespacesAndNewlines),
                isFavorite: isFavorite
            )
        }
    }
}
