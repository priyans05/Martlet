extension ShellViewModel {
    enum ViewEvent {
        case selectSection(LibrarySection)
        case selectReading(Reading.ID?)
        case showPanel(Bool)
        case selectPanel(Panel)
    }
}
