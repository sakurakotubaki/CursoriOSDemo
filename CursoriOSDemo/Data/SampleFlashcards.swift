import SwiftUI

enum SampleFlashcards {
    static let cards: [Flashcard] = [
        Flashcard(
            topic: "Swift",
            question: "Optional とは？",
            answer: "値が存在しない可能性を表す型。nil を安全に扱える。",
            accentColor: Color(red: 1.0, green: 0.45, blue: 0.2)
        ),
        Flashcard(
            topic: "Swift",
            question: "struct と class の違いは？",
            answer: "struct は値型、class は参照型。Swift では struct を優先する。",
            accentColor: Color(red: 1.0, green: 0.45, blue: 0.2)
        ),
        Flashcard(
            topic: "iOS",
            question: "SwiftUI とは？",
            answer: "宣言的 UI フレームワーク。状態に応じて UI が自動更新される。",
            accentColor: Color(red: 0.3, green: 0.6, blue: 1.0)
        ),
        Flashcard(
            topic: "iOS",
            question: "@State とは？",
            answer: "View 内のローカル状態を保持するプロパティラッパー。",
            accentColor: Color(red: 0.3, green: 0.6, blue: 1.0)
        ),
        Flashcard(
            topic: "一般",
            question: "HTTP と HTTPS の違いは？",
            answer: "HTTPS は SSL/TLS で通信を暗号化した HTTP。",
            accentColor: Color(red: 0.4, green: 0.85, blue: 0.55)
        ),
        Flashcard(
            topic: "一般",
            question: "API とは？",
            answer: "Application Programming Interface。ソフトウェア同士の接続規約。",
            accentColor: Color(red: 0.4, green: 0.85, blue: 0.55)
        ),
        Flashcard(
            topic: "Git",
            question: "git commit とは？",
            answer: "変更をローカルリポジトリに記録する操作。",
            accentColor: Color(red: 0.95, green: 0.35, blue: 0.55)
        ),
        Flashcard(
            topic: "Git",
            question: "ブランチとは？",
            answer: "開発ラインを分岐させ、並行作業を可能にする仕組み。",
            accentColor: Color(red: 0.95, green: 0.35, blue: 0.55)
        ),
        Flashcard(
            topic: "SwiftUI",
            question: "Animation の基本は？",
            answer: "withAnimation や .animation 修飾子で状態変化を滑らかにする。",
            accentColor: Color(red: 0.7, green: 0.45, blue: 1.0)
        ),
        Flashcard(
            topic: "SwiftUI",
            question: "Preview とは？",
            answer: "#Preview マクロで Xcode キャンバスに UI を即座に表示できる。",
            accentColor: Color(red: 0.7, green: 0.45, blue: 1.0)
        ),
    ]
}
