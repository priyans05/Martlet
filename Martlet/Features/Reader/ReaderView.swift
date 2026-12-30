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
                Text(.readerIntroduction).font(.title2.bold())
                Text(reading.explanation).lineSpacing(5)
                Text(.readerExample).font(.title2.bold())
                ScrollView(.horizontal) {
                    Text(reading.example)
                        .font(.system(.body, design: .monospaced))
                        .lineSpacing(5)
                        .padding()
                }
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
                Label(.readerSample, systemImage: "doc.text")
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
