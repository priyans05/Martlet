import Foundation
import Testing
@testable import Martlet

@MainActor
struct AgentSettingsTests {
    @Test func `model and effort choices stay with their provider across launches`() throws {
        let suite = UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let dependencies = AgentSettingsViewModel.Dependencies(models: AgentModel.samples, defaults: defaults)
        let settings = AgentSettingsViewModel(dependencies: dependencies)
        settings.handleEvent(.appeared)
        let model = try #require(settings.viewState.models.last)
        settings.handleEvent(.selectModel(model))
        settings.handleEvent(.selectEffort(.high))

        settings.handleEvent(.selectProvider(.claude))
        let simple = try #require(settings.viewState.models.first { $0.efforts.isEmpty })
        settings.handleEvent(.selectModel(simple))
        settings.handleEvent(.selectEffort(.high))
        #expect(settings.viewState.effort == nil)

        let reopened = AgentSettingsViewModel(dependencies: dependencies)
        reopened.handleEvent(.appeared)
        #expect(reopened.viewState.model == model)
        #expect(reopened.viewState.effort == .high)
        reopened.handleEvent(.selectProvider(.claude))
        #expect(reopened.viewState.model == simple)
        #expect(reopened.viewState.effort == nil)
    }
}
