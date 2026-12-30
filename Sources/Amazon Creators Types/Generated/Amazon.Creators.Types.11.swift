public import JSON

extension Amazon.Creators {
    public enum Availability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case includeOutOfStock
        case other(String)
    }
}

extension Amazon.Creators.Availability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Available": .available
            case "IncludeOutOfStock": .includeOutOfStock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "Available"
        case .includeOutOfStock: "IncludeOutOfStock"
        case .other(let value): value
        }
    }
}
