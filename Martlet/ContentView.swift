import SwiftUI

struct ContentView: View {
    var body: some View {
        ContentUnavailableView(
            "Martlet",
            systemImage: "bird",
            description: Text("Learn Swift on Mac.")
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ContentView()
}
