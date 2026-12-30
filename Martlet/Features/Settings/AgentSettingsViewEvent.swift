extension AgentSettingsViewModel {
    enum ViewEvent {
        case appeared
        case selectProvider(AgentProvider?)
        case selectModel(AgentModel?)
        case selectEffort(AgentModel.Effort?)
    }
}
