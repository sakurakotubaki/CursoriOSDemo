import SwiftUI

struct ContentView: View {
    var body: some View {
        FlashcardDeckView(cards: SampleFlashcards.cards)
    }
}

#Preview {
    ContentView()
}
