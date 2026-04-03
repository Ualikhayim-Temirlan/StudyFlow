import SwiftUI

struct QuizView: View {
    @EnvironmentObject private var flashcardsVM: FlashcardsViewModel
    @EnvironmentObject private var quizVM: QuizViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if let question = quizVM.currentQuestion {
                    Text("Вопрос \(quizVM.progressText)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(question.prompt)
                        .font(.title3.weight(.semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))

                    ForEach(question.options, id: \.self) { option in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                quizVM.selectAnswer(option)
                            }
                        } label: {
                            HStack {
                                Text(option)
                                    .foregroundStyle(.primary)
                                Spacer()
                                if quizVM.showResult, option == question.correctAnswer {
                                    Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
                                }
                                if quizVM.showResult,
                                   let selected = quizVM.selectedAnswer,
                                   selected == option,
                                   option != question.correctAnswer {
                                    Image(systemName: "xmark.circle.fill").foregroundStyle(.red)
                                }
                            }
                            .padding()
                            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                        .disabled(quizVM.showResult)
                    }

                    if quizVM.showResult {
                        Button("Следующий") {
                            withAnimation(.spring(duration: 0.35)) {
                                quizVM.nextQuestion()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .padding(.top, 4)
                    }
                } else {
                    VStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .font(.largeTitle)
                            .foregroundStyle(.blue)
                        Text("Квиз завершен или недостаточно карточек")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                        Button("Начать заново") {
                            quizVM.load(from: flashcardsVM.flashcards)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Quiz Mode")
            .onAppear {
                if quizVM.totalQuestions == 0 {
                    quizVM.load(from: flashcardsVM.flashcards)
                }
            }
        }
    }
}
