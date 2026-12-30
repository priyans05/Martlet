import SwiftUI

@main
struct MartletApp: App {
    var body: some Scene {
        WindowGroup {
            ShellView(viewModel: ShellViewModel(dependencies: .init(readings: Reading.samples)))
        }

        Settings {
            AgentSettingsView(viewModel: AgentSettingsViewModel(
                dependencies: .init(models: AgentModel.samples, defaults: .standard)
            ))
        }
        .defaultSize(Layout.settingsIdealSize)
        .windowResizability(.contentSize)
    }
}
