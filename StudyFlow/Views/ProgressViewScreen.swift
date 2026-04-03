import SwiftUI

struct ProgressViewScreen: View {
    @EnvironmentObject private var progressVM: ProgressViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                StatCardView(title: "Всего попыток", value: "\(progressVM.stats.totalAttempts)", systemImage: "arrow.trianglehead.clockwise")
                StatCardView(title: "Правильных ответов", value: "\(progressVM.stats.correctAnswers)", systemImage: "checkmark.circle")
                StatCardView(title: "Успешность", value: String(format: "%.1f%%", progressVM.stats.correctPercentage), systemImage: "chart.pie.fill")

                Button(role: .destructive) {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        progressVM.reset()
                    }
                } label: {
                    Text("Сбросить прогресс")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .padding(.top, 8)

                Spacer()
            }
            .padding()
            .navigationTitle("Прогресс")
        }
    }
}
