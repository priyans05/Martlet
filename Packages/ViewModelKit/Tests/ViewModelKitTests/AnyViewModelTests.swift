import Observation
import SwiftUI
import Testing
import ViewModelKit

@MainActor
struct AnyViewModelTests {
    @Test func `sending an event updates the state the view reads`() {
        let viewModel = AnyViewModel(SearchViewModel())

        viewModel.send(.queryChanged("actor"))

        #expect(viewModel.viewState.query == "actor")
    }

    @Test func `views reading a view model are told when its state changes`() async {
        let viewModel = AnyViewModel(SearchViewModel())

        await confirmation { changed in
            withObservationTracking {
                _ = viewModel.viewState.query
            } onChange: {
                changed()
            }
            viewModel.send(.queryChanged("actor"))
        }
    }

    @Test func `editing a bound field sends an event and shows the state the view model chose`() {
        let viewModel = SearchViewModel()
        let query = AnyViewModel(viewModel).binding(\.query, send: SearchEvent.queryChanged)

        query.wrappedValue = "a query that is too long"

        #expect(viewModel.receivedEvents == [.queryChanged("a query that is too long")])
        #expect(query.wrappedValue == "a query th")
    }

    @Test func `wrappers are equal only when they share a view model`() {
        let viewModel = SearchViewModel()

        #expect(AnyViewModel(viewModel) == AnyViewModel(viewModel))
        #expect(AnyViewModel(viewModel) != AnyViewModel(SearchViewModel()))
        #expect(Set([AnyViewModel(viewModel), AnyViewModel(viewModel)]).count == 1)
    }

    @Test func `a preview shows its state and ignores events by default`() {
        let viewModel = AnyViewModel<SearchState, SearchEvent>.preview(SearchState(query: "actor"))

        viewModel.send(.queryChanged("async"))

        #expect(viewModel.viewState.query == "actor")
    }

    @Test func `a preview that ignores events doesn't redraw its views`() async {
        let viewModel = AnyViewModel<SearchState, SearchEvent>.preview(SearchState(query: "actor"))

        await confirmation(expectedCount: 0) { changed in
            withObservationTracking {
                _ = viewModel.viewState.query
            } onChange: {
                changed()
            }
            viewModel.send(.queryChanged("async"))
        }
    }

    @Test func `a preview can respond to events`() {
        let viewModel = AnyViewModel<SearchState, SearchEvent>.preview(SearchState()) { state, event in
            switch event {
            case .queryChanged(let query): state.query = query
            }
        }

        viewModel.send(.queryChanged("async"))

        #expect(viewModel.viewState.query == "async")
    }
}

private struct SearchState {
    var query = ""
}

private enum SearchEvent: Equatable {
    case queryChanged(String)
}

@Observable
private final class SearchViewModel: ViewModel {
    private(set) var viewState = SearchState()
    private(set) var receivedEvents: [SearchEvent] = []

    func handleEvent(_ event: SearchEvent) {
        receivedEvents.append(event)
        switch event {
        case .queryChanged(let query): viewState.query = String(query.prefix(10))
        }
    }
}
