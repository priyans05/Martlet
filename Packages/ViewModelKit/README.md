# ViewModelKit

A small view model pattern for SwiftUI, built on `@Observable`. Supports macOS 15 and iOS 18 or later.

- **`ViewModel`** holds one `ViewState` and receives every `ViewEvent`.
- **`ViewState`** is an `@Observable` class, so SwiftUI updates only the views that read the property that changed.
- **`AnyViewModel`** wraps a view model for a view to use. Views read state and send events. The wrapper exposes the state object, so its properties retain their own access levels.

## Write a view model

```swift
import Observation
import ViewModelKit

@Observable
final class SearchState {
    fileprivate(set) var query: String
    fileprivate(set) var results: [String]

    init(query: String = "", results: [String] = []) {
        self.query = query
        self.results = results
    }

    fileprivate func reset() {
        query = ""
        results = []
    }
}

enum SearchEvent {
    case queryChanged(String)
    case cleared
}

@Observable
final class SearchViewModel: ViewModel {
    struct Dependencies {
        var search: (String) -> [String]
    }

    let viewState = SearchState()
    private let dependencies: Dependencies

    init(dependencies: Dependencies) {
        self.dependencies = dependencies
    }

    func handleEvent(_ event: SearchEvent) {
        switch event {
        case .queryChanged(let query):
            viewState.query = query
            viewState.results = dependencies.search(query)
        case .cleared:
            viewState.reset()
        }
    }
}
```

- **Keep writes in the view model.** This single-file example uses `fileprivate(set)` to restrict setters to the file. Martlet keeps state in a separate file with module-visible setters. Code review enforces the convention that views send events for all edits. See [ADR-001](../../docs/adr/001-viewmodel-observable.md).
- **Reset with a method** instead of replacing the state object, so no view keeps the old one.
- **The state is shared, not copied.** To compare before and after, save the values you need, not the state object.

A struct also works, for a small screen or when you need to copy and compare the whole state. Any change then updates every view that reads the state.

## Use it in a view

```swift
import SwiftUI
import ViewModelKit

struct SearchView: View {
    let viewModel: AnyViewModel<SearchState, SearchEvent>

    var body: some View {
        VStack {
            TextField("Search", text: viewModel.binding(\.query, send: SearchEvent.queryChanged))
            List(viewModel.viewState.results, id: \.self) { Text($0) }
            Button("Clear") { viewModel.send(.cleared) }
        }
    }
}

struct SearchScreen: View {
    @State private var viewModel = SearchViewModel(
        dependencies: .init(search: { query in ["actor", "async"].filter { $0.hasPrefix(query) } })
    )

    var body: some View {
        SearchView(viewModel: AnyViewModel(viewModel))
    }
}
```

Update a bound value before `handleEvent` returns. If it changes later, the text field can briefly show the old value.

## Preview any state

```swift
#Preview("Results") {
    SearchView(viewModel: .preview(SearchState(query: "a", results: ["actor", "async"])))
}

#Preview("Interactive") {
    SearchView(viewModel: .preview(SearchState()) { state, event in
        switch event {
        case .queryChanged(let query): state = SearchState(query: query, results: state.results)
        case .cleared: state = SearchState()
        }
    })
}
```

Create a new state for each preview, so previews don't affect each other.

## Navigation

`AnyViewModel` is `Hashable`, so it can be used in a navigation route. Two are equal when they wrap the same view model.
