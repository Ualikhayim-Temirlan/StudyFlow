import Foundation

struct ProgressStats: Codable {
    var totalQuestions: Int
    var correctAnswers: Int
    var totalAttempts: Int

    static let empty = ProgressStats(totalQuestions: 0, correctAnswers: 0, totalAttempts: 0)

    var correctPercentage: Double {
        guard totalAttempts > 0 else { return 0 }
        return (Double(correctAnswers) / Double(totalAttempts)) * 100
    }
}
