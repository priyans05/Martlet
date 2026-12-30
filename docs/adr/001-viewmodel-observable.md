# ADR-001: View models with `@Observable`

**Status:** Accepted · 29 December 2026 · Amended 30 December 2026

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

- **Views treat state as read-only by convention.** Every user action goes through `handleEvent`. For text fields and toggles, `viewModel.binding(\.query, send: SearchEvent.queryChanged)` turns each edit into an event.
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

Views and view models share the same state instance. Separating the state and its write helpers across files requires module-visible setters. Code review enforces the read-only convention for views. Tests should capture individual values before a change because retaining the instance does not preserve a snapshot.

## Rules

1. **Only the view model writes state.** Define the nested `@Observable` class in a separate file such as `ShellViewState.swift`. Keep event handling in the view model and group state updates in a private extension at the bottom of `ShellViewModel.swift`. Views send events through `AnyViewModel` and use its event bindings for controls.
2. **Pass dependencies in** through a `Dependencies` struct. `init` starts no work.

## Not chosen

- **A struct for `ViewState`.** The compiler keeps it read-only and it's easy to copy and compare, but any change updates every view that reads the state. It still works for small screens.
- **Separate properties on the view model, without `ViewState`.** Updates are just as precise, but we lose the single state object that makes previews simple.
- **Binding controls directly to writable state.** Text fields need less code, but changes can skip `handleEvent`, which makes them harder to trace and test.

## Revisit if

Direct writes from views become a recurring problem. Consider exposing a read-only state protocol to enforce the boundary at compile time.
