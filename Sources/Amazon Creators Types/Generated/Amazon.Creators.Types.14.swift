public import JSON

extension Amazon.Creators {
    public enum SortBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avgCustomerReviews
        case featured
        case newestArrivals
        case priceHighToLow
        case priceLowToHigh
        case relevance
        case other(String)
    }
}

extension Amazon.Creators.SortBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AvgCustomerReviews": .avgCustomerReviews
            case "Featured": .featured
            case "NewestArrivals": .newestArrivals
            case "Price:HighToLow": .priceHighToLow
            case "Price:LowToHigh": .priceLowToHigh
            case "Relevance": .relevance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avgCustomerReviews: "AvgCustomerReviews"
        case .featured: "Featured"
        case .newestArrivals: "NewestArrivals"
        case .priceHighToLow: "Price:HighToLow"
        case .priceLowToHigh: "Price:LowToHigh"
        case .relevance: "Relevance"
        case .other(let value): value
        }
    }
}
