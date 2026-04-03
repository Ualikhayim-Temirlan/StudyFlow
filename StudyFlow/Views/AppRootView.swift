import SwiftUI

struct AppRootView: View {
    @StateObject private var sessionVM = SessionViewModel()
    @StateObject private var flashcardsVM = FlashcardsViewModel()
    @StateObject private var progressVM: ProgressViewModel
    @StateObject private var quizVM: QuizViewModel

    init() {
        let progress = ProgressViewModel()
        _progressVM = StateObject(wrappedValue: progress)
        _quizVM = StateObject(wrappedValue: QuizViewModel(progressViewModel: progress))
    }

    var body: some View {
        Group {
            if sessionVM.user.isLoggedIn {
                MainTabView()
                    .environmentObject(sessionVM)
                    .environmentObject(flashcardsVM)
                    .environmentObject(progressVM)
                    .environmentObject(quizVM)
                    .onAppear {
                        progressVM.updateTotalQuestions(flashcardsVM.flashcards.count)
                    }
                    .onChange(of: flashcardsVM.flashcards.count) { _, newValue in
                        progressVM.updateTotalQuestions(newValue)
                    }
            } else {
                LoginView()
                    .environmentObject(sessionVM)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: sessionVM.user.isLoggedIn)
    }
}
