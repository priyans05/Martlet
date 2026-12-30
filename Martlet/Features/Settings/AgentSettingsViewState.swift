import Observation

extension AgentSettingsViewModel {
    @Observable
    final class ViewState {
        var selection: AgentProvider? = .codex
        var models: [AgentModel] = []
        var model: AgentModel?
        var effort: AgentModel.Effort?
    }
}
