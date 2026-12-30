import Observation

extension AnyViewModel {
    @MainActor
    public static func preview(
        _ viewState: ViewState,
        onEvent update: ((inout ViewState, ViewEvent) -> Void)? = nil
    ) -> AnyViewModel {
        AnyViewModel(PreviewModel(viewState: viewState, update: update))
    }
}

@Observable
private final class PreviewModel<ViewState, ViewEvent>: ViewModel {
    private(set) var viewState: ViewState
    @ObservationIgnored private let update: ((inout ViewState, ViewEvent) -> Void)?

    init(viewState: ViewState, update: ((inout ViewState, ViewEvent) -> Void)?) {
        self.viewState = viewState
        self.update = update
    }

    func handleEvent(_ event: ViewEvent) {
        update?(&viewState, event)
    }
}
