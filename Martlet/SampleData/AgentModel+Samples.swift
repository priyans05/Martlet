extension AgentModel {
    static func samples(for provider: AgentProvider) -> [AgentModel] {
        switch provider {
        case .codex:
            [
                .init(id: "gpt-6.3-astra", name: "GPT-6.3 Astra", efforts: [.light, .medium, .pro]),
                .init(id: "gpt-6.2-sol", name: "GPT-6.2 Sol", efforts: [.low, .medium, .high, .extraHigh])
            ]
        case .claude:
            [
                .init(id: "opus", name: "Claude Opus", efforts: [.low, .medium, .high, .max]),
                .init(id: "sonnet", name: "Claude Sonnet", efforts: [.low, .medium, .high]),
                .init(id: "haiku", name: "Claude Haiku", efforts: [])
            ]
        case .antigravity:
            [
                .init(id: "neon", name: "Gemini Neon", efforts: [.low, .medium, .high, .extraHigh]),
                .init(id: "flash", name: "Gemini Flash", efforts: [.low, .high])
            ]
        case .ollama:
            [
                .init(id: "gpt-oss:20b", name: "gpt-oss:20b", efforts: [.low, .medium, .high]),
                .init(id: "llama3.2", name: "Llama 3.2", efforts: [])
            ]
        case .omlx:
            [
                .init(id: "qwen3-8b", name: "Qwen3 8B", efforts: []),
                .init(id: "gemma-3-4b", name: "Gemma 3 4B", efforts: [])
            ]
        case .lmStudio:
            [
                .init(id: "gemma-3-12b", name: "Gemma 3 12B", efforts: []),
                .init(id: "gpt-oss:20b", name: "gpt-oss:20b", efforts: [.low, .medium, .high])
            ]
        }
    }
}
