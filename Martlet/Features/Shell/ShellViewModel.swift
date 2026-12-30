import Foundation
import Observation
import ViewModelKit

@MainActor @Observable
final class ShellViewModel: ViewModel {
    let viewState = ViewState()
    private let dependencies: Dependencies

    init(dependencies: Dependencies) {
        self.dependencies = dependencies
        select(.proposals)
    }

    func handleEvent(_ event: ViewEvent) {
        switch event {
        case .selectSection(let section):
            if section != viewState.section { select(section) }
        case .selectReading(let id):
            selectReading(id)
        case .showPanel(let show):
            showPanel(show)
        case .selectPanel(let panel):
            selectPanel(panel)
        }
    }
}

extension ShellViewModel {
    struct Dependencies {
        let readings: [Reading]
    }
}

extension ShellViewModel {
    enum Panel: Hashable, CaseIterable {
        case notes
        case ask

        var title: LocalizedStringResource {
            switch self {
            case .notes: .panelNotes
            case .ask: .panelAsk
            }
        }
    }
}

private extension ShellViewModel {
    func select(_ section: LibrarySection) {
        let readings = dependencies.readings.filter { $0.section == section }
        updateSection(section, readings: readings)
    }

    func updateSection(_ section: LibrarySection, readings: [Reading]) {
        viewState.section = section
        viewState.readings = readings
        viewState.selection = readings.first?.id
    }

    func selectReading(_ id: Reading.ID?) {
        viewState.selection = id
    }

    func showPanel(_ show: Bool) {
        viewState.showsPanel = show
    }

    func selectPanel(_ panel: Panel) {
        viewState.panel = panel
    }
}
