import Foundation
import Observation
import ViewModelKit

@MainActor @Observable
final class AgentSettingsViewModel: ViewModel {
    struct Dependencies {
        let models: (AgentProvider) -> [AgentModel]
        let defaults: UserDefaults
    }

    let viewState = ViewState()
    private let dependencies: Dependencies

    init(dependencies: Dependencies) {
        self.dependencies = dependencies
    }

    func handleEvent(_ event: ViewEvent) {
        switch event {
        case .appeared:
            selectProvider(viewState.selection)
        case .selectProvider(let provider):
            selectProvider(provider)
        case .selectModel(let model):
            guard let model, viewState.models.contains(model), let provider = viewState.selection else { return }
            dependencies.defaults.set(model.id, forKey: modelKey(provider))
            updateModel(model, provider: provider)
        case .selectEffort(let effort):
            guard let provider = viewState.selection, let model = viewState.model,
                  let effort, model.efforts.contains(effort) else { return }
            dependencies.defaults.set(effort.rawValue, forKey: effortKey(provider, model))
            updateEffort(effort)
        }
    }
}

private extension AgentSettingsViewModel {
    func modelKey(_ provider: AgentProvider) -> String {
        "preview.\(provider.rawValue).model"
    }

    func effortKey(_ provider: AgentProvider, _ model: AgentModel) -> String {
        "preview.\(provider.rawValue).\(model.id).effort"
    }

    func selectProvider(_ provider: AgentProvider?) {
        guard let provider else { return }
        let models = dependencies.models(provider)
        let saved = dependencies.defaults.string(forKey: modelKey(provider))
        viewState.selection = provider
        viewState.models = models
        updateModel(models.first { $0.id == saved } ?? models.first, provider: provider)
    }

    func updateModel(_ model: AgentModel?, provider: AgentProvider) {
        viewState.model = model
        guard let model else {
            updateEffort(nil)
            return
        }
        let saved = dependencies.defaults.string(forKey: effortKey(provider, model))
        let preferred = model.efforts.first { $0.rawValue == saved }
        updateEffort(preferred ?? model.efforts.first { $0 == .medium } ?? model.efforts.first)
    }

    func updateEffort(_ effort: AgentModel.Effort?) {
        viewState.effort = effort
    }
}
