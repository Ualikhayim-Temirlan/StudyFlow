import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var sessionVM: SessionViewModel

    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Главная", systemImage: "house.fill")
                }

            FlashcardsListView()
                .tabItem {
                    Label("Карточки", systemImage: "rectangle.stack.fill")
                }

            QuizView()
                .tabItem {
                    Label("Квиз", systemImage: "questionmark.circle.fill")
                }

            ProgressViewScreen()
                .tabItem {
                    Label("Прогресс", systemImage: "chart.bar.fill")
                }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Выйти") {
                    sessionVM.logout()
                }
            }
        }
    }
}
