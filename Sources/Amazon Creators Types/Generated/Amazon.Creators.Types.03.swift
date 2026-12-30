public import JSON

extension Amazon.Creators {
    public enum FeedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productFeeds
        case dealsFeeds
        case other(String)
    }
}

extension Amazon.Creators.FeedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT_FEEDS": .productFeeds
            case "DEALS_FEEDS": .dealsFeeds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productFeeds: "PRODUCT_FEEDS"
        case .dealsFeeds: "DEALS_FEEDS"
        case .other(let value): value
        }
    }
}
