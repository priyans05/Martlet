import Observation

extension ShellViewModel {
    @Observable
    final class ViewState {
        var section: LibrarySection = .proposals
        var readings: [Reading] = []
        var selection: Reading.ID?
        var showsPanel = true
        var panel: Panel = .ask

        var reading: Reading? {
            readings.first { $0.id == selection }
        }
    }
}
