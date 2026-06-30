import SwiftUI

struct ContentView: View {
    @State private var viewModel = CoffeeTimerViewModel()

    var body: some View {
        CoffeeTimerView(viewModel: viewModel)
    }
}

struct CoffeeTimerView: View {
    @Bindable var viewModel: CoffeeTimerViewModel
    @State private var showCompletionAlert = false

    private let coffeeBrown = Color(red: 0.44, green: 0.26, blue: 0.15)

    var body: some View {
        VStack(spacing: 32) {
            header

            Text(viewModel.formattedRemainingTime)
                .font(.system(size: 72, weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(viewModel.state == .finished ? .green : coffeeBrown)
                .contentTransition(.numericText())
                .animation(.default, value: viewModel.remainingSeconds)

            if viewModel.canAdjustDuration {
                durationControls
            }

            primaryActionButton

            if viewModel.state == .running || viewModel.state == .paused {
                secondaryControls
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(red: 0.98, green: 0.96, blue: 0.93))
        .task(id: viewModel.state) {
            while viewModel.state == .running {
                try? await Task.sleep(for: .seconds(1))
                guard !Task.isCancelled, viewModel.state == .running else { return }
                viewModel.tick()
            }
        }
        .alert("抽出完了！", isPresented: $showCompletionAlert) {
            Button("OK") {
                viewModel.acknowledgeFinished()
            }
        } message: {
            Text("おいしいコーヒーのできあがりです。")
        }
        .onChange(of: viewModel.state) { _, newState in
            if newState == .finished {
                showCompletionAlert = true
            }
        }
    }

    private var header: some View {
        HStack(spacing: 8) {
            Image(systemName: "cup.and.saucer.fill")
                .font(.title2)
                .foregroundStyle(coffeeBrown)
            Text("コーヒータイマー")
                .font(.title2.bold())
                .foregroundStyle(coffeeBrown)
        }
    }

    private var durationControls: some View {
        HStack(spacing: 24) {
            Button {
                viewModel.decrementDuration()
            } label: {
                Image(systemName: "minus.circle.fill")
                    .font(.system(size: 44))
                    .foregroundStyle(coffeeBrown)
            }

            Text("\(viewModel.durationSeconds)秒")
                .font(.title3.bold())
                .foregroundStyle(.secondary)
                .frame(minWidth: 80)

            Button {
                viewModel.incrementDuration()
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 44))
                    .foregroundStyle(coffeeBrown)
            }
        }
    }

    private var primaryActionButton: some View {
        Button {
            switch viewModel.state {
            case .idle, .paused:
                viewModel.start()
            case .running:
                viewModel.pause()
            case .finished:
                viewModel.acknowledgeFinished()
            }
        } label: {
            Label(primaryButtonTitle, systemImage: primaryButtonIcon)
                .font(.title2.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
        }
        .buttonStyle(.borderedProminent)
        .tint(coffeeBrown)
    }

    private var primaryButtonTitle: String {
        switch viewModel.state {
        case .idle:
            return "抽出スタート"
        case .running:
            return "一時停止"
        case .paused:
            return "再開"
        case .finished:
            return "OK"
        }
    }

    private var primaryButtonIcon: String {
        switch viewModel.state {
        case .idle, .paused:
            return "play.fill"
        case .running:
            return "pause.fill"
        case .finished:
            return "checkmark"
        }
    }

    private var secondaryControls: some View {
        Button("リセット") {
            viewModel.reset()
        }
        .font(.body.bold())
        .foregroundStyle(.secondary)
    }
}

#Preview("待機中") {
    ContentView()
}

#Preview("実行中") {
    @Previewable @State var viewModel = CoffeeTimerViewModel(previewState: .running, remainingSeconds: 18)
    CoffeeTimerView(viewModel: viewModel)
}

#Preview("完了") {
    @Previewable @State var viewModel = CoffeeTimerViewModel(previewState: .finished, remainingSeconds: 0)
    CoffeeTimerView(viewModel: viewModel)
}
