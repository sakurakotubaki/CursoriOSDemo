import SwiftUI

struct FlashcardView: View {
    let card: Flashcard
    @Binding var isFlipped: Bool

    var body: some View {
        ZStack {
            cardFace(text: card.question, label: "QUESTION", icon: "questionmark.circle.fill")
                .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
                .opacity(isFlipped ? 0 : 1)

            cardFace(text: card.answer, label: "ANSWER", icon: "lightbulb.fill")
                .rotation3DEffect(.degrees(isFlipped ? 0 : -180), axis: (x: 0, y: 1, z: 0))
                .opacity(isFlipped ? 1 : 0)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 340)
        .contentShape(RoundedRectangle(cornerRadius: 24))
        .onTapGesture {
            flipCard()
        }
    }

    private func cardFace(text: String, label: String, icon: String) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [
                            card.accentColor.opacity(0.25),
                            Color.white.opacity(0.08),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    card.accentColor.opacity(0.6),
                                    Color.white.opacity(0.15),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
                .shadow(color: card.accentColor.opacity(0.35), radius: 20, y: 10)

            VStack(spacing: 20) {
                HStack {
                    Label(card.topic, systemImage: "tag.fill")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(card.accentColor)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(card.accentColor.opacity(0.15), in: Capsule())

                    Spacer()

                    Image(systemName: icon)
                        .font(.title3)
                        .foregroundStyle(card.accentColor.opacity(0.8))
                }

                Spacer()

                Text(text)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)

                Spacer()

                Text(label)
                    .font(.caption2.weight(.bold))
                    .tracking(2)
                    .foregroundStyle(.white.opacity(0.4))
            }
            .padding(24)
        }
    }

    private func flipCard() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        withAnimation(.spring(response: 0.5, dampingFraction: 0.75)) {
            isFlipped.toggle()
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        FlashcardView(
            card: SampleFlashcards.cards[0],
            isFlipped: .constant(false)
        )
        .padding()
    }
}
