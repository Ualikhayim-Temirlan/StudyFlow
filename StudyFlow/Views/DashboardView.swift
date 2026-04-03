import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var progressVM: ProgressViewModel
    @EnvironmentObject private var flashcardsVM: FlashcardsViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    StatCardView(title: "Всего вопросов", value: "\(progressVM.stats.totalQuestions)", systemImage: "list.bullet.rectangle")
                    StatCardView(title: "Правильных ответов", value: "\(progressVM.stats.correctAnswers)", systemImage: "checkmark.seal.fill")
                    StatCardView(title: "Точность", value: String(format: "%.1f%%", progressVM.stats.correctPercentage), systemImage: "percent")

                    if !flashcardsVM.favoriteCards.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Избранные карточки")
                                .font(.headline)
                            ForEach(flashcardsVM.favoriteCards.prefix(3)) { card in
                                FlashcardRowView(card: card)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding()
            }
            .navigationTitle("Dashboard")
        }
    }
}
