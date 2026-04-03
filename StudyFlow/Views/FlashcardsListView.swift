import SwiftUI

struct FlashcardsListView: View {
    @EnvironmentObject private var flashcardsVM: FlashcardsViewModel
    @State private var showAddSheet = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(flashcardsVM.flashcards) { card in
                    NavigationLink {
                        FlashcardEditorView(mode: .edit(card)) { updated in
                            flashcardsVM.updateCard(updated)
                        }
                    } label: {
                        FlashcardRowView(card: card)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    flashcardsVM.deleteCard(id: card.id)
                                } label: {
                                    Label("Удалить", systemImage: "trash")
                                }
                            }
                            .swipeActions(edge: .leading, allowsFullSwipe: true) {
                                Button {
                                    withAnimation(.spring(duration: 0.3)) {
                                        flashcardsVM.toggleFavorite(for: card)
                                    }
                                } label: {
                                    Label(card.isFavorite ? "Из избранного" : "В избранное", systemImage: card.isFavorite ? "star.slash" : "star")
                                }
                                .tint(.yellow)
                            }
                    }
                }
                .onDelete(perform: flashcardsVM.deleteCards)
            }
            .navigationTitle("Flashcards")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                NavigationStack {
                    FlashcardEditorView(mode: .create) { created in
                        flashcardsVM.addCard(question: created.question, answer: created.answer, category: created.category)
                    }
                }
            }
        }
    }
}
