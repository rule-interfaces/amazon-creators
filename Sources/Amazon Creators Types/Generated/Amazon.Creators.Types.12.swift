public import JSON

extension Amazon.Creators {
    public enum DeliveryFlag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonGlobal
        case freeShipping
        case fulfilledByAmazon
        case prime
        case other(String)
    }
}

extension Amazon.Creators.DeliveryFlag {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AmazonGlobal": .amazonGlobal
            case "FreeShipping": .freeShipping
            case "FulfilledByAmazon": .fulfilledByAmazon
            case "Prime": .prime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonGlobal: "AmazonGlobal"
        case .freeShipping: "FreeShipping"
        case .fulfilledByAmazon: "FulfilledByAmazon"
        case .prime: "Prime"
        case .other(let value): value
        }
    }
}
