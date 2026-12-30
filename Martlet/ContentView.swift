import SwiftUI
import ViewModelKit

struct ContentView: View {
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

private extension ContentView {
    var sidebar: some View {
        List(selection: selectedSection) {
            librarySection
            personalSection
        }
    }

    var librarySection: some View {
        Section("Library") {
            rows([.proposals, .book, .articles, .videos, .documentation])
        }
    }

    var personalSection: some View {
        Section("Yours") {
            rows([.notes, .highlights, .chats])
        }
    }

    func rows(_ sections: [LibrarySection]) -> some View {
        ForEach(sections, id: \.self) { section in
            Label(section.rawValue, systemImage: section.symbol)
        }
    }
}

private extension ContentView {
    var readingList: some View {
        List(viewState.readings, selection: selectedReading) { item in
            readingRow(item)
        }
        .overlay {
            if viewState.readings.isEmpty {
                emptyReadingList
            }
        }
        .navigationTitle(viewState.section.rawValue)
        .navigationSplitViewColumnWidth(min: 200, ideal: 270)
    }

    func readingRow(_ item: Reading) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(item.id)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(item.title)
                .font(.headline)
            Text(item.summary)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, 6)
    }

    var emptyReadingList: some View {
        ContentUnavailableView(
            viewState.section.rawValue,
            systemImage: viewState.section.symbol,
            description: Text("No sample items")
        )
    }
}

private extension ContentView {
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
                "No readings here yet",
                systemImage: viewState.section.symbol,
                description: Text("Try Proposals or Swift Book.")
            )
        } else {
            ContentUnavailableView("Select a reading", systemImage: "book")
        }
    }
}

private extension ContentView {
    var studyPanel: some View {
        VStack(spacing: 20) {
            panelPicker
            panelContent
            Spacer(minLength: 0)
        }
        .padding()
        .inspectorColumnWidth(min: 240, ideal: 290, max: 400)
    }

    var panelPicker: some View {
        Picker("Study panel", selection: selectedPanel) {
            ForEach(ShellViewModel.Panel.allCases, id: \.self) { panel in
                Text(panel.rawValue)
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
                    "No notes",
                    systemImage: "note.text",
                    description: Text(reading.title)
                )
            }
        } else {
            ContentUnavailableView("No reading open", systemImage: "book.closed")
        }
    }
}

private extension ContentView {
    var panelToggleButton: some View {
        Button("Toggle Notes and Ask", systemImage: "sidebar.right") {
            viewModel.send(.showPanel(!viewState.showsPanel))
        }
    }
}

private extension ContentView {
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
    ContentView(viewModel: ShellViewModel(dependencies: .init(readings: Reading.samples)))
}
