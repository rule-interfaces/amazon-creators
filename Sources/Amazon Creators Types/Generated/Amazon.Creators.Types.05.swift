public import JSON

extension Amazon.Creators {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case new
        case other(String)
    }
}

extension Amazon.Creators.Condition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Any": .any
            case "New": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "Any"
        case .new: "New"
        case .other(let value): value
        }
    }
}
