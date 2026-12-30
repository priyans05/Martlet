import SwiftUI
import ViewModelKit

struct AgentSettingsView: View {
    @ScaledMetric private var minimumHeight = Layout.settingsMinimumSize.height
    @State private var viewModel: AnyViewModel<AgentSettingsViewModel.ViewState, AgentSettingsViewModel.ViewEvent>

    private var viewState: AgentSettingsViewModel.ViewState { viewModel.viewState }

    init(viewModel: some ViewModel<AgentSettingsViewModel.ViewState, AgentSettingsViewModel.ViewEvent>) {
        _viewModel = State(initialValue: AnyViewModel(viewModel))
    }

    var body: some View {
        HStack(spacing: 0) {
            providerList
            Divider()
                .ignoresSafeArea(edges: .top)
            if let provider = viewState.selection {
                details(for: provider)
            }
        }
        .frame(
            minWidth: Layout.settingsMinimumSize.width,
            minHeight: minimumHeight
        )
        .background(SettingsWindowSizing())
        .toolbarBackgroundVisibility(.hidden, for: .windowToolbar)
        .onAppear { viewModel.send(.appeared) }
    }
}

private extension AgentSettingsView {
    var providerList: some View {
        List(selection: viewModel.binding(\.selection, send: AgentSettingsViewModel.ViewEvent.selectProvider)) {
            Section(.settingsCloudAgents) {
                rows([.codex, .claude, .antigravity])
            }
            Section(.settingsLocalProviders) {
                rows([.ollama, .omlx, .lmStudio])
            }
        }
        .listStyle(.sidebar)
        .containerRelativeFrame(.horizontal) { width, _ in
            let range = Layout.providerListWidth
            return min(max(width / 3, range.lowerBound), range.upperBound)
        }
        .accessibilityLabel(Text(.settingsAgents))
    }

    func rows(_ providers: [AgentProvider]) -> some View {
        ForEach(providers, id: \.self) { provider in
            Text(provider.name)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.vertical, Spacing.xSmall)
        }
    }

    func details(for provider: AgentProvider) -> some View {
        Form {
            Section {
                header(for: provider)
            }
            Section {
                modelPicker
                if let model = viewState.model, !model.efforts.isEmpty {
                    effortPicker(model)
                }
            } footer: {
                Text(.settingsPreview)
            }
        }
        .formStyle(.grouped)
    }

    func header(for provider: AgentProvider) -> some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: Spacing.medium) {
                identity(for: provider)
                Spacer()
                connectButton
            }
            VStack(alignment: .leading, spacing: Spacing.medium) {
                identity(for: provider)
                connectButton
            }
        }
    }

    var connectButton: some View {
        Button(.settingsConnect) {}
            .disabled(true)
    }

    func identity(for provider: AgentProvider) -> some View {
        HStack(spacing: Spacing.medium) {
            if let logo = provider.logo {
                Image(logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: Layout.providerIconSize, height: Layout.providerIconSize)
                    .accessibilityHidden(true)
            }
            VStack(alignment: .leading, spacing: Spacing.xSmall) {
                Text(provider.name)
                    .font(Typography.sectionTitle)
                    .accessibilityAddTraits(.isHeader)
                Text(provider.developer ?? .settingsLocal)
                    .foregroundStyle(.secondary)
            }
            .fixedSize(horizontal: false, vertical: true)
        }
        .frame(minHeight: Layout.providerIconSize)
    }

    var modelPicker: some View {
        setting(.settingsModel) {
            Picker(.settingsModel, selection: viewModel.binding(\.model, send: AgentSettingsViewModel.ViewEvent.selectModel)) {
                ForEach(viewState.models) { model in
                    Text(verbatim: model.name).tag(model)
                }
            }
        }
    }

    func effortPicker(_ model: AgentModel) -> some View {
        setting(.settingsEffort) {
            Picker(.settingsEffort, selection: viewModel.binding(\.effort, send: AgentSettingsViewModel.ViewEvent.selectEffort)) {
                ForEach(model.efforts, id: \.self) { effort in
                    Text(effort.title).tag(effort)
                }
            }
        }
    }

    func setting(_ title: LocalizedStringResource, @ViewBuilder picker: () -> some View) -> some View {
        let control = picker().pickerStyle(.menu).labelsHidden()
        return ViewThatFits(in: .horizontal) {
            HStack {
                Text(title)
                    .accessibilityHidden(true)
                Spacer()
                control.fixedSize()
            }
            VStack(alignment: .leading, spacing: Spacing.small) {
                Text(title)
                    .accessibilityHidden(true)
                    .fixedSize(horizontal: false, vertical: true)
                control
            }
        }
    }
}

private struct SettingsWindowSizing: NSViewRepresentable {
    final class WindowAnchor: NSView {
        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            window?.styleMask.insert(.resizable)
        }
    }

    func makeNSView(context: Context) -> WindowAnchor { WindowAnchor() }
    func updateNSView(_ nsView: WindowAnchor, context: Context) {}
}
