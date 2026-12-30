import SwiftUI

enum AgentProvider: String, Hashable {
    case codex, claude, antigravity, ollama, omlx, lmStudio

    var name: LocalizedStringResource {
        switch self {
        case .codex: .settingsCodex
        case .claude: .settingsClaude
        case .antigravity: .settingsAntigravity
        case .ollama: .settingsOllama
        case .omlx: .settingsOmlx
        case .lmStudio: .settingsLmStudio
        }
    }

    var developer: LocalizedStringResource? {
        switch self {
        case .codex: .settingsOpenAI
        case .claude: .settingsAnthropic
        case .antigravity: .settingsGoogle
        case .ollama, .omlx, .lmStudio: nil
        }
    }

    var logo: ImageResource? {
        switch self {
        case .codex: .providerCodex
        case .claude: nil
        case .antigravity: .providerAntigravity
        case .ollama: .providerOllama
        case .omlx: .providerOmlx
        case .lmStudio: .providerLmStudio
        }
    }
}
