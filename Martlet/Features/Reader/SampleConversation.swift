import SwiftUI

struct SampleConversation: View {
    let reading: Reading

    var body: some View {
        ScrollView {
            content
        }
    }
}

private extension SampleConversation {
    var content: some View {
        VStack(alignment: .leading, spacing: Spacing.large) {
            question
            answer
            sampleLabel
        }
        .textSelection(.enabled)
    }

    var question: some View {
        Text(reading.question)
            .padding(Spacing.medium)
            .readingBlock(.tint.opacity(0.12))
            .frame(maxWidth: .infinity, alignment: .trailing)
    }

    var answer: some View {
        Text(reading.answer)
            .lineSpacing(Spacing.xSmall)
    }

    var sampleLabel: some View {
        Text(.panelSample)
            .font(Typography.caption)
            .foregroundStyle(.secondary)
    }
}
