import SwiftUI

struct ReaderView: View {
    let reading: Reading

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(reading.id).font(.headline).foregroundStyle(.secondary)
                    Text(reading.title).font(.system(size: 32, weight: .bold))
                    Text(reading.summary).foregroundStyle(.secondary)
                }
                Divider()
                Text("Introduction").font(.title2.bold())
                Text(reading.explanation).lineSpacing(5)
                Text("Example").font(.title2.bold())
                ScrollView(.horizontal) {
                    Text(reading.example)
                        .font(.system(.body, design: .monospaced))
                        .lineSpacing(5)
                        .padding()
                }
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
                Label("Sample reading", systemImage: "doc.text")
                    .font(.callout).foregroundStyle(.secondary)
            }
            .font(.system(size: 16))
            .textSelection(.enabled)
            .frame(maxWidth: 680, alignment: .leading)
            .padding(32)
            .frame(maxWidth: .infinity)
        }
        .frame(minWidth: 350)
    }
}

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
                Text("Sample conversation").font(.caption).foregroundStyle(.secondary)
            }
            .textSelection(.enabled)
        }
    }
}
