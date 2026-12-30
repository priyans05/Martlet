import Observation

@MainActor
public protocol ViewModel<ViewState, ViewEvent>: AnyObject, Observable {
    associatedtype ViewState
    associatedtype ViewEvent

    var viewState: ViewState { get }

    func handleEvent(_ event: ViewEvent)
}
