import SwiftUI

struct FlashcardRowView: View {
    let card: Flashcard

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(card.category)
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.blue.opacity(0.15), in: Capsule())

                Spacer()

                if card.isFavorite {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .transition(.scale.combined(with: .opacity))
                }
            }

            Text(card.question)
                .font(.headline)
                .lineLimit(2)

            Text(card.answer)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .padding(.vertical, 4)
    }
}
