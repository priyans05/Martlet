import Foundation

struct AgentModel: Identifiable, Hashable {
    let id: String
    let name: String
    let efforts: [Effort]

    enum Effort: String {
        case light, low, medium, high, extraHigh, pro, max

        var title: LocalizedStringResource {
            switch self {
            case .light: .effortLight
            case .low: .effortLow
            case .medium: .effortMedium
            case .high: .effortHigh
            case .extraHigh: .effortExtraHigh
            case .pro: .effortPro
            case .max: .effortMax
            }
        }
    }
}
