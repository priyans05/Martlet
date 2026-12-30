import SwiftUI
import ViewModelKit

struct ShellView: View {
    @State private var viewModel: AnyViewModel<ShellViewModel.ViewState, ShellViewModel.ViewEvent>

    private var viewState: ShellViewModel.ViewState { viewModel.viewState }

    init(viewModel: some ViewModel<ShellViewModel.ViewState, ShellViewModel.ViewEvent>) {
        _viewModel = State(initialValue: AnyViewModel(viewModel))
    }

    var body: some View {
        NavigationSplitView {
            sidebar
        } content: {
            readingList
        } detail: {
            reader
        }
        .inspector(isPresented: isPanelPresented) {
            studyPanel
        }
        .toolbar {
            panelToggleButton
        }
    }
}

private extension ShellView {
    var sidebar: some View {
        List(selection: selectedSection) {
            librarySection
            personalSection
        }
    }

    var librarySection: some View {
        Section(.sidebarLibrary) {
            rows([.proposals, .book, .articles, .videos, .documentation])
        }
    }

    var personalSection: some View {
        Section(.sidebarYours) {
            rows([.notes, .highlights, .chats])
        }
    }

    func rows(_ sections: [LibrarySection]) -> some View {
        ForEach(sections, id: \.self) { section in
            Label(section.title, systemImage: section.symbol)
        }
    }
}

private extension ShellView {
    var readingList: some View {
        List(viewState.readings, selection: selectedReading) { item in
            readingRow(item)
        }
        .overlay {
            if viewState.readings.isEmpty {
                emptyReadingList
            }
        }
        .navigationTitle(viewState.section.title)
        .navigationSplitViewColumnWidth(min: 200, ideal: 270)
    }

    func readingRow(_ item: Reading) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xSmall) {
            Text(item.id)
                .font(Typography.caption)
                .foregroundStyle(.secondary)
            Text(item.title)
                .font(Typography.headline)
            Text(item.summary)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, Spacing.small)
    }

    var emptyReadingList: some View {
        ContentUnavailableView(
            viewState.section.title,
            systemImage: viewState.section.symbol,
            description: Text(.listNoSamples)
        )
    }
}

private extension ShellView {
    @ViewBuilder
    var reader: some View {
        if let reading = viewState.reading {
            ReaderView(reading: reading)
                .id(reading.id)
        } else {
            emptyReader
        }
    }

    @ViewBuilder
    var emptyReader: some View {
        if viewState.readings.isEmpty {
            ContentUnavailableView(
                .readerEmpty,
                systemImage: viewState.section.symbol,
                description: Text(.readerSuggestion)
            )
        } else {
            ContentUnavailableView(.readerSelect, systemImage: "book")
        }
    }
}

private extension ShellView {
    var studyPanel: some View {
        VStack(spacing: Spacing.xLarge) {
            panelPicker
            panelContent
            Spacer(minLength: 0)
        }
        .padding(Spacing.large)
        .inspectorColumnWidth(min: 240, ideal: 290, max: 400)
    }

    var panelPicker: some View {
        Picker(.panelTitle, selection: selectedPanel) {
            ForEach(ShellViewModel.Panel.allCases, id: \.self) { panel in
                Text(panel.title)
            }
        }
        .pickerStyle(.segmented)
        .labelsHidden()
    }

    @ViewBuilder
    var panelContent: some View {
        if let reading = viewState.reading {
            switch viewState.panel {
            case .ask:
                SampleConversation(reading: reading)
                    .id(reading.id)
            case .notes:
                ContentUnavailableView(
                    .panelNoNotes,
                    systemImage: "note.text",
                    description: Text(reading.title)
                )
            }
        } else {
            ContentUnavailableView(.panelNoReading, systemImage: "book.closed")
        }
    }
}

private extension ShellView {
    var panelToggleButton: some View {
        Button(.panelToggle, systemImage: "sidebar.right") {
            viewModel.send(.showPanel(!viewState.showsPanel))
        }
    }
}

private extension ShellView {
    var selectedSection: Binding<LibrarySection> {
        viewModel.binding(\.section, send: ShellViewModel.ViewEvent.selectSection)
    }

    var selectedReading: Binding<Reading.ID?> {
        viewModel.binding(\.selection, send: ShellViewModel.ViewEvent.selectReading)
    }

    var isPanelPresented: Binding<Bool> {
        viewModel.binding(\.showsPanel, send: ShellViewModel.ViewEvent.showPanel)
    }

    var selectedPanel: Binding<ShellViewModel.Panel> {
        viewModel.binding(\.panel, send: ShellViewModel.ViewEvent.selectPanel)
    }
}

#Preview {
    ShellView(viewModel: ShellViewModel(dependencies: .init(readings: Reading.samples)))
}
