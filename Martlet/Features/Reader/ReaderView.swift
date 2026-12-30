import SwiftUI

struct ReaderView: View {
    let reading: Reading

    @ScaledMetric(relativeTo: .body) private var readingSize = Typography.readingSize

    var body: some View {
        ScrollView {
            content
        }
        .frame(minWidth: 350)
    }
}

private extension ReaderView {
    var content: some View {
        VStack(alignment: .leading, spacing: Spacing.xLarge) {
            header
            Divider()
            introduction
            codeExample
            sampleLabel
        }
        .font(.system(size: readingSize))
        .textSelection(.enabled)
        .frame(maxWidth: Layout.readingMaxWidth, alignment: .leading)
        .padding(Spacing.xxLarge)
        .frame(maxWidth: .infinity)
    }

    var header: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            Text(reading.id)
                .font(Typography.headline)
                .foregroundStyle(.secondary)
            Text(reading.title)
                .font(Typography.pageTitle)
            Text(reading.summary)
                .foregroundStyle(.secondary)
        }
    }

    var introduction: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            Text(.readerIntroduction)
                .font(Typography.sectionTitle)
            Text(reading.explanation)
                .lineSpacing(Spacing.xSmall)
        }
    }

    var codeExample: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            Text(.readerExample)
                .font(Typography.sectionTitle)
            ScrollView(.horizontal) {
                Text(reading.example)
                    .font(Typography.code)
                    .lineSpacing(Spacing.xSmall)
                    .padding(Spacing.large)
            }
            .readingBlock(.quaternary)
        }
    }

    var sampleLabel: some View {
        Label(.readerSample, systemImage: "doc.text")
            .font(Typography.callout)
            .foregroundStyle(.secondary)
    }
}
