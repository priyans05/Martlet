public struct AnyViewModel<ViewState, ViewEvent> {
    private let viewModel: any ViewModel<ViewState, ViewEvent>

    public init(_ viewModel: some ViewModel<ViewState, ViewEvent>) {
        self.viewModel = viewModel
    }

    @MainActor
    public var viewState: ViewState {
        viewModel.viewState
    }

    @MainActor
    public func send(_ event: ViewEvent) {
        viewModel.handleEvent(event)
    }
}

extension AnyViewModel: Hashable {
    public static func == (lhs: AnyViewModel, rhs: AnyViewModel) -> Bool {
        lhs.viewModel === rhs.viewModel
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(viewModel))
    }
}
