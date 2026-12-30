#if canImport(AppKit)
import AppKit
import Observation
import SwiftUI
import Testing
import ViewModelKit

@MainActor
struct RedrawTests {
    @Test func `changing one property redraws only the views that read it`() async throws {
        let viewModel = AnyViewModel(PlayerViewModel())
        let redraws = Redraws()
        let window = NSWindow(contentViewController: NSHostingController(
            rootView: VStack {
                TitleView(viewModel: viewModel, redraws: redraws)
                ProgressLabel(viewModel: viewModel, redraws: redraws)
            }
        ))
        window.layoutIfNeeded()
        let titleRedraws = redraws.title
        let progressRedraws = redraws.progress
        #expect(titleRedraws > 0)

        for second in 1...3 {
            viewModel.send(.progressed(second))
            try await waitUntil { redraws.shownProgress == second }
        }

        #expect(redraws.progress > progressRedraws)
        #expect(redraws.title == titleRedraws)
    }

    private func waitUntil(_ condition: () -> Bool) async throws {
        for _ in 0..<200 where !condition() {
            try await Task.sleep(for: .milliseconds(10))
        }
        try #require(condition())
    }
}

@MainActor
private final class Redraws {
    var title = 0
    var progress = 0
    var shownProgress = 0
}

@Observable
private final class PlayerState {
    fileprivate(set) var title = "Actors"
    fileprivate(set) var progress = 0
}

private enum PlayerEvent {
    case progressed(Int)
}

@Observable
private final class PlayerViewModel: ViewModel {
    let viewState = PlayerState()

    func handleEvent(_ event: PlayerEvent) {
        switch event {
        case .progressed(let second): viewState.progress = second
        }
    }
}

private struct TitleView: View {
    let viewModel: AnyViewModel<PlayerState, PlayerEvent>
    let redraws: Redraws

    var body: some View {
        let _ = redraws.title += 1
        Text(viewModel.viewState.title)
    }
}

private struct ProgressLabel: View {
    let viewModel: AnyViewModel<PlayerState, PlayerEvent>
    let redraws: Redraws

    var body: some View {
        let _ = redraws.progress += 1
        let _ = redraws.shownProgress = viewModel.viewState.progress
        Text("\(viewModel.viewState.progress)")
    }
}
#endif
