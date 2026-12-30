# ADR-001: View models with `@Observable`

**Status:** Accepted · 29 December 2026

## Decision

Every screen with its own logic has a view model with two parts: a `ViewState` class that says what to show, and a `ViewEvent` enum that says what happened. View models use Swift's Observation framework, not Combine.

```swift
@MainActor
protocol ViewModel<ViewState, ViewEvent>: AnyObject, Observable {
    associatedtype ViewState
    associatedtype ViewEvent

    var viewState: ViewState { get }
    func handleEvent(_ event: ViewEvent)
}
```

`ViewState` is an `@Observable` class, so SwiftUI updates only the views that read the property that changed.

Views don't use the view model directly. They get an `AnyViewModel`, a wrapper that can read the state and send events:

- **State is read-only for views.** Every change goes through `handleEvent`. For text fields and toggles, `viewModel.binding(\.query, send: SearchEvent.queryChanged)` turns each edit into an event.
- **Previews use the same type.** `AnyViewModel.preview(state)` shows any state without real dependencies. An optional closure makes the preview interactive.
- **It works in navigation routes.** `AnyViewModel` is `Hashable`, so view models don't have to be.

Both types live in a local Swift package, [`ViewModelKit`](../../Packages/ViewModelKit), which has no dependencies outside Apple's frameworks and nothing specific to Martlet.

## Why

- **Easy to test and preview:** dependencies are passed in, and any screen state can be created directly.
- **Easy to follow:** each screen has one place for its state and one way to change it.
- **Only the affected views update.** We changed `results` 20 times on a small screen and counted view updates:

| `ViewState` | View reading `query` | View reading `results` | View reading neither |
|---|---|---|---|
| Struct | 20 | 20 | 0 |
| `@Observable` class | 0 | 20 | 0 |

The cost is that a class is shared, not copied. The compiler can't guarantee that views only read it, and tests can't keep an old copy of the whole state to compare with. Rule 1 covers the first part.

## Rules

1. **Mark every `ViewState` property `fileprivate(set)`** and keep the state in the same file as its view model, so only the view model can change it.
2. **Pass dependencies in** through a `Dependencies` struct. `init` starts no work.

## Not chosen

- **A struct for `ViewState`.** The compiler keeps it read-only and it's easy to copy and compare, but any change updates every view that reads the state. It still works for small screens.
- **Separate properties on the view model, without `ViewState`.** Updates are just as precise, but we lose the single state object that makes previews simple.
- **State that views can change directly.** Text fields need less code, but changes can skip `handleEvent`, which makes them harder to trace and test.

## Revisit if

Views often end up changing state directly because `fileprivate(set)` was forgotten.
