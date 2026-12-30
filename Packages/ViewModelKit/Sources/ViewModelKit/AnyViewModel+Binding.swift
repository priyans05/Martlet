import SwiftUI

extension AnyViewModel {
    @MainActor
    public func binding<Value>(
        _ value: KeyPath<ViewState, Value>,
        send event: @escaping (Value) -> ViewEvent
    ) -> Binding<Value> {
        Binding(
            get: { viewState[keyPath: value] },
            set: { send(event($0)) }
        )
    }
}
