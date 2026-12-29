# ADR-001: View models with `@Observable`

**Status:** Proposed · 29 December 2026

## Decision

Every screen with its own logic has a view model with two parts: a `ViewState` struct that says what to show, and a `ViewEvent` enum that says what happened. View models use Swift's Observation framework, not Combine.

```swift
@MainActor
protocol ViewModel<ViewEvent, ViewState>: AnyObject, Observable, Hashable {
    associatedtype ViewEvent
    associatedtype ViewState

    var viewState: ViewState { get set }
    func handleEvent(_ event: ViewEvent)
}
```

Two helpers go with it:

- **`AnyViewModel`** wraps any view model with the same event and state types. Views don't need generics, `@Bindable` works, and a wrapped view model can be used in a navigation route.
- **`PreviewViewModel`** shows any state in a SwiftUI preview without real dependencies. An optional reducer makes the preview interactive.

All three live in a local Swift package that imports only `Foundation` and `Observation`.

## Why

- **Easy to test and preview:** dependencies are passed in, and any screen state can be created directly.
- **Easy to follow:** each screen has one place for its state and one way to receive actions.

The cost is less precise updates. `@Observable` tracks `viewState` as a single property, so changing one field updates every view that reads any part of it. We measured this in a prototype with 575 proposals:

| Change | Where the changing value lives | View updates |
|---|---|---|
| Audio progress, 50 times | In the screen's `ViewState` | Whole screen: 50 |
| Audio progress, 50 times | In its own `@Observable` model | Whole screen: 0, audio bar: 50 |
| Loading flag, 20 times | In `ViewState`, beside the proposals | Proposal count label: 20 |
| Loading flag, 20 times | In a separate property (no `ViewState`) | Proposal count label: 0 |

This is fine for ordinary actions such as typing a search or opening a page. Rules 1 and 2 cover the cases where it isn't.

## Rules

1. **Keep fast-changing values out of `ViewState`.** Streaming chat replies and audio progress each get a small `@Observable` model of their own.
2. **Give rows only the values they show,** such as an ID and a title. Don't pass them the screen's view model.
3. **Pass dependencies in** through a `Dependencies` struct. `init` starts no work.
4. **Start async work from `handleEvent`.** Keep the `Task`, and cancel it when it is replaced or the screen goes away. Put the work in an `async` method that tests can await directly.
5. **Skip the view model** for simple views that only display values.

## Not chosen

- **A separate observable property for each value, without `ViewState`:** updates are more precise, but we lose the single state value that makes previews and tests simple.
- **A `run() async` method on the protocol:** SwiftUI would cancel it automatically, but every view model would have a second way to start work. We accept managing tasks ourselves (rule 4).

## Revisit if

- A screen is measurably slow because of `ViewState` updates, even with rules 1 and 2 followed.
- Managing tasks by hand keeps causing bugs.
