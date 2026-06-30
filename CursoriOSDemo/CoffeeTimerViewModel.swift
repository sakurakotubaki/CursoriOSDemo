import UIKit

enum BrewTimerState: Equatable, Sendable {
    case idle
    case running
    case paused
    case finished
}

@Observable
final class CoffeeTimerViewModel {
    private static let durationKey = "brewDuration"
    private static let minDuration = 5
    private static let maxDuration = 300
    private static let step = 5

    var durationSeconds: Int {
        didSet {
            UserDefaults.standard.set(durationSeconds, forKey: Self.durationKey)
            if state == .idle {
                remainingSeconds = durationSeconds
            }
        }
    }

    var remainingSeconds: Int
    var state: BrewTimerState = .idle

    nonisolated init() {
        let saved = UserDefaults.standard.integer(forKey: Self.durationKey)
        let initialDuration = saved >= Self.minDuration ? saved : 30
        durationSeconds = initialDuration
        remainingSeconds = initialDuration
    }

    #if DEBUG
    nonisolated init(previewState: BrewTimerState, durationSeconds: Int = 30, remainingSeconds: Int? = nil) {
        self.durationSeconds = durationSeconds
        self.remainingSeconds = remainingSeconds ?? durationSeconds
        self.state = previewState
    }
    #endif

    var formattedRemainingTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    var canAdjustDuration: Bool {
        state == .idle
    }

    func incrementDuration() {
        guard canAdjustDuration else { return }
        durationSeconds = min(durationSeconds + Self.step, Self.maxDuration)
    }

    func decrementDuration() {
        guard canAdjustDuration else { return }
        durationSeconds = max(durationSeconds - Self.step, Self.minDuration)
    }

    func start() {
        switch state {
        case .idle:
            remainingSeconds = durationSeconds
            state = .running
        case .paused:
            state = .running
        case .running, .finished:
            break
        }
    }

    func pause() {
        guard state == .running else { return }
        state = .paused
    }

    func reset() {
        state = .idle
        remainingSeconds = durationSeconds
    }

    func tick() {
        guard state == .running else { return }

        if remainingSeconds > 0 {
            remainingSeconds -= 1
        }

        if remainingSeconds == 0 {
            state = .finished
            Task { @MainActor in
                triggerHaptic()
            }
        }
    }

    func acknowledgeFinished() {
        guard state == .finished else { return }
        reset()
    }

    @MainActor
    private func triggerHaptic() {
        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.prepare()
        generator.impactOccurred()
    }
}
