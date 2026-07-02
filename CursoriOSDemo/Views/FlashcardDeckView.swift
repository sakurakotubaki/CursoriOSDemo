import SwiftUI

struct FlashcardDeckView: View {
    let cards: [Flashcard]

    @State private var currentIndex = 0
    @State private var isFlipped = false
    @State private var slideOffset: CGFloat = 0
    @State private var cardOpacity: Double = 1

    private var currentCard: Flashcard {
        cards[currentIndex]
    }

    private var isFirst: Bool { currentIndex == 0 }
    private var isLast: Bool { currentIndex == cards.count - 1 }

    var body: some View {
        ZStack {
            backgroundGradient

            VStack(spacing: 32) {
                header
                cardArea
                progressDots
                navigationButtons
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
        }
    }

    private var backgroundGradient: some View {
        LinearGradient(
            colors: [
                Color(red: 0.08, green: 0.06, blue: 0.18),
                Color(red: 0.12, green: 0.08, blue: 0.28),
                Color(red: 0.06, green: 0.12, blue: 0.24),
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("Flashcards")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.white)

            Text("\(currentIndex + 1) / \(cards.count)")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.white.opacity(0.5))
        }
    }

    private var cardArea: some View {
        FlashcardView(card: currentCard, isFlipped: $isFlipped)
            .offset(x: slideOffset)
            .opacity(cardOpacity)
            .gesture(
                DragGesture(minimumDistance: 30)
                    .onEnded { value in
                        let threshold: CGFloat = 60
                        if value.translation.width < -threshold {
                            goToNext()
                        } else if value.translation.width > threshold {
                            goToPrevious()
                        }
                    }
            )
    }

    private var progressDots: some View {
        HStack(spacing: 8) {
            ForEach(cards.indices, id: \.self) { index in
                Circle()
                    .fill(index == currentIndex ? currentCard.accentColor : Color.white.opacity(0.2))
                    .frame(width: index == currentIndex ? 10 : 7, height: index == currentIndex ? 10 : 7)
                    .animation(.spring(response: 0.3), value: currentIndex)
            }
        }
    }

    private var navigationButtons: some View {
        HStack(spacing: 16) {
            navButton(title: "前へ", icon: "chevron.left", disabled: isFirst) {
                goToPrevious()
            }

            if isLast {
                navButton(title: "最初から", icon: "arrow.counterclockwise", disabled: false) {
                    goToFirst()
                }
            } else {
                navButton(title: "次へ", icon: "chevron.right", disabled: false) {
                    goToNext()
                }
            }
        }
    }

    private func navButton(title: String, icon: String, disabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.body.weight(.semibold))
                .foregroundStyle(disabled ? .white.opacity(0.3) : .white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.white.opacity(disabled ? 0.05 : 0.12))
                )
        }
        .disabled(disabled)
    }

    private func goToNext() {
        guard !isLast else { return }
        transition(to: currentIndex + 1, direction: -1)
    }

    private func goToPrevious() {
        guard !isFirst else { return }
        transition(to: currentIndex - 1, direction: 1)
    }

    private func goToFirst() {
        transition(to: 0, direction: 1)
    }

    private func transition(to index: Int, direction: CGFloat) {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()

        withAnimation(.easeIn(duration: 0.15)) {
            slideOffset = direction * 80
            cardOpacity = 0
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            currentIndex = index
            isFlipped = false
            slideOffset = -direction * 80

            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                slideOffset = 0
                cardOpacity = 1
            }
        }
    }
}

#Preview {
    FlashcardDeckView(cards: SampleFlashcards.cards)
}
