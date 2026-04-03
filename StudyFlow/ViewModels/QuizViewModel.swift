import Foundation

final class QuizViewModel: ObservableObject {
    @Published private(set) var currentQuestion: QuizQuestion?
    @Published private(set) var questionIndex = 0
    @Published private(set) var totalQuestions = 0
    @Published private(set) var selectedAnswer: String?
    @Published private(set) var showResult = false
    @Published private(set) var isLastAnswerCorrect = false

    private var questions: [QuizQuestion] = []
    private let progressViewModel: ProgressViewModel

    init(progressViewModel: ProgressViewModel) {
        self.progressViewModel = progressViewModel
    }

    func load(from flashcards: [Flashcard]) {
        questions = flashcards.compactMap { card in
            makeQuizQuestion(from: card, pool: flashcards)
        }.shuffled()

        questionIndex = 0
        totalQuestions = questions.count
        selectedAnswer = nil
        showResult = false
        currentQuestion = questions.first
    }

    func selectAnswer(_ answer: String) {
        guard let question = currentQuestion, !showResult else { return }

        selectedAnswer = answer
        isLastAnswerCorrect = (answer == question.correctAnswer)
        showResult = true
        progressViewModel.registerQuizResult(isCorrect: isLastAnswerCorrect)
    }

    func nextQuestion() {
        guard questionIndex + 1 < questions.count else {
            currentQuestion = nil
            return
        }

        questionIndex += 1
        currentQuestion = questions[questionIndex]
        selectedAnswer = nil
        showResult = false
    }

    var progressText: String {
        guard totalQuestions > 0 else { return "0/0" }
        return "\(min(questionIndex + 1, totalQuestions))/\(totalQuestions)"
    }

    private func makeQuizQuestion(from card: Flashcard, pool: [Flashcard]) -> QuizQuestion? {
        let otherAnswers = pool
            .filter { $0.id != card.id }
            .map(\.answer)
            .shuffled()

        let incorrect = Array(otherAnswers.prefix(3))
        guard incorrect.count == 3 else { return nil }

        let options = (incorrect + [card.answer]).shuffled()
        return QuizQuestion(prompt: card.question, options: options, correctAnswer: card.answer)
    }
}
