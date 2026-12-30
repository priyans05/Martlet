import SwiftUI
import ViewModelKit

struct ContentView: View {
    @State private var model = AnyViewModel(ShellViewModel(dependencies: .init(readings: Reading.samples)))

    private var state: ShellViewModel.ViewState { model.viewState }

    var body: some View {
        NavigationSplitView {
            List(selection: model.binding(\.section, send: ShellViewModel.ViewEvent.selectSection)) {
                Section("Library") {
                    rows([.proposals, .book, .articles, .videos, .documentation])
                }
                Section("Yours") {
                    rows([.notes, .highlights, .chats])
                }
            }
            .navigationSplitViewColumnWidth(min: 160, ideal: 190)
        } content: {
            List(state.readings, selection: model.binding(\.selection, send: ShellViewModel.ViewEvent.selectReading)) { item in
                VStack(alignment: .leading, spacing: 5) {
                    Text(item.id).font(.caption).foregroundStyle(.secondary)
                    Text(item.title).font(.headline)
                    Text(item.summary).foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.vertical, 6)
            }
            .overlay {
                if state.readings.isEmpty {
                    ContentUnavailableView(state.section.rawValue, systemImage: state.section.symbol,
                                           description: Text("No sample items"))
                }
            }
            .navigationTitle(state.section.rawValue)
            .navigationSplitViewColumnWidth(min: 200, ideal: 270)
        } detail: {
            if let reading = state.reading {
                ReaderView(reading: reading).id(reading.id)
            } else if state.readings.isEmpty {
                ContentUnavailableView("No readings here yet", systemImage: state.section.symbol,
                                       description: Text("Try Proposals or Swift Book."))
            } else {
                ContentUnavailableView("Select a reading", systemImage: "book")
            }
        }
        .inspector(isPresented: model.binding(\.showsPanel, send: ShellViewModel.ViewEvent.showPanel)) {
            VStack(spacing: 20) {
                Picker("Study panel", selection: model.binding(\.panel, send: ShellViewModel.ViewEvent.selectPanel)) {
                    ForEach(ShellViewModel.Panel.allCases, id: \.self) { panel in
                        Text(panel.rawValue)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                if let reading = state.reading {
                    if state.panel == .ask {
                        SampleConversation(reading: reading).id(reading.id)
                    } else {
                        ContentUnavailableView("No notes", systemImage: "note.text",
                                               description: Text(reading.title))
                    }
                } else {
                    ContentUnavailableView("No reading open", systemImage: "book.closed")
                }
                Spacer(minLength: 0)
            }
            .padding()
            .inspectorColumnWidth(min: 240, ideal: 290, max: 400)
        }
        .toolbar {
            Button("Toggle Notes and Ask", systemImage: "sidebar.right") {
                model.send(.showPanel(!state.showsPanel))
            }
        }
    }

    private func rows(_ sections: [LibrarySection]) -> some View {
        ForEach(sections, id: \.self) { section in
            Label(section.rawValue, systemImage: section.symbol)
        }
    }
}

#Preview {
    ContentView()
}
