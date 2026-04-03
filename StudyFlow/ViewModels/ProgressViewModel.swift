import Foundation

final class ProgressViewModel: ObservableObject {
    @Published private(set) var stats: ProgressStats

    private let dataManager: DataManager

    init(dataManager: DataManager = .shared) {
        self.dataManager = dataManager
        self.stats = dataManager.loadProgress()
    }

    func updateTotalQuestions(_ total: Int) {
        stats.totalQuestions = total
        persist()
    }

    func registerQuizResult(isCorrect: Bool) {
        stats.totalAttempts += 1
        if isCorrect {
            stats.correctAnswers += 1
        }
        persist()
    }

    func reset() {
        stats = .empty
        persist()
    }

    private func persist() {
        dataManager.saveProgress(stats)
    }
}
