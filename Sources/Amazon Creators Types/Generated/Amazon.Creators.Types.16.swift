public import JSON

extension Amazon.Creators {
    public enum ReportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creatorCentral
        case creatorConnections
        case other(String)
    }
}

extension Amazon.Creators.ReportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATOR_CENTRAL": .creatorCentral
            case "CREATOR_CONNECTIONS": .creatorConnections
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creatorCentral: "CREATOR_CENTRAL"
        case .creatorConnections: "CREATOR_CONNECTIONS"
        case .other(let value): value
        }
    }
}
