import SwiftUI

struct SampleConversation: View {
    let reading: Reading

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(reading.question)
                    .padding(10)
                    .background(.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                    .frame(maxWidth: .infinity, alignment: .trailing)
                Text(reading.answer).lineSpacing(4)
                Text(.panelSample).font(.caption).foregroundStyle(.secondary)
            }
            .textSelection(.enabled)
        }
    }
}
