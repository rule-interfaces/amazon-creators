public import JSON

extension Amazon.Creators {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case haul
        case subscribeAndSave
        case lightningDeal
        case other(String)
    }
}

extension Amazon.Creators.OfferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HAUL": .haul
            case "SUBSCRIBE_AND_SAVE": .subscribeAndSave
            case "LIGHTNING_DEAL": .lightningDeal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .haul: "HAUL"
        case .subscribeAndSave: "SUBSCRIBE_AND_SAVE"
        case .lightningDeal: "LIGHTNING_DEAL"
        case .other(let value): value
        }
    }
}
