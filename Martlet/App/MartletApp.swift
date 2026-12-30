import SwiftUI

@main
struct MartletApp: App {
    var body: some Scene {
        WindowGroup {
            ShellView(viewModel: ShellViewModel(dependencies: .init(readings: Reading.samples)))
        }
        .defaultSize(width: 1360, height: 820)
    }
}
