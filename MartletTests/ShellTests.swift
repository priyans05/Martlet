import Testing
@testable import Martlet

@MainActor
struct ShellTests {
    @Test func `switching sections replaces the reading and clears it for an empty section`() {
        let model = ShellViewModel(dependencies: .init(readings: Reading.samples))
        model.handleEvent(.selectReading("SE-0413"))
        #expect(model.viewState.reading?.title == "Typed throws")
        model.handleEvent(.selectSection(.book))
        #expect(model.viewState.reading?.section == .book)
        model.handleEvent(.selectSection(.articles))
        #expect(model.viewState.selection == nil)
        #expect(model.viewState.reading == nil)
    }
}
