import Foundation
import Observation
import ViewModelKit

@MainActor @Observable
final class ShellViewModel: ViewModel {
    struct Dependencies {
        let readings: [Reading]
    }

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

    @Observable
    final class ViewState {
        fileprivate(set) var section: LibrarySection = .proposals
        fileprivate(set) var readings: [Reading] = []
        fileprivate(set) var selection: Reading.ID?
        fileprivate(set) var showsPanel = true
        fileprivate(set) var panel: Panel = .ask

        var reading: Reading? {
            readings.first { $0.id == selection }
        }
    }

    enum ViewEvent {
        case selectSection(LibrarySection)
        case selectReading(Reading.ID?)
        case showPanel(Bool)
        case selectPanel(Panel)
    }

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
            viewState.selection = id
        case .showPanel(let show):
            viewState.showsPanel = show
        case .selectPanel(let panel):
            viewState.panel = panel
        }
    }

    private func select(_ section: LibrarySection) {
        viewState.section = section
        viewState.readings = dependencies.readings.filter { $0.section == section }
        viewState.selection = viewState.readings.first?.id
    }
}
