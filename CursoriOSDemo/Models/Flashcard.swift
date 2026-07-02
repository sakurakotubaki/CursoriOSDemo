import SwiftUI

struct Flashcard: Identifiable, Equatable {
    let id = UUID()
    let topic: String
    let question: String
    let answer: String
    let accentColor: Color

    init(topic: String, question: String, answer: String, accentColor: Color) {
        self.topic = topic
        self.question = question
        self.answer = answer
        self.accentColor = accentColor
    }
}
