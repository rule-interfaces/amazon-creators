public import JSON

extension Amazon.Creators {
    public enum SavingBasisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listPrice
        case lowestPrice
        case lowestPriceStrikethrough
        case wasPrice
        case other(String)
    }
}

extension Amazon.Creators.SavingBasisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIST_PRICE": .listPrice
            case "LOWEST_PRICE": .lowestPrice
            case "LOWEST_PRICE_STRIKETHROUGH": .lowestPriceStrikethrough
            case "WAS_PRICE": .wasPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listPrice: "LIST_PRICE"
        case .lowestPrice: "LOWEST_PRICE"
        case .lowestPriceStrikethrough: "LOWEST_PRICE_STRIKETHROUGH"
        case .wasPrice: "WAS_PRICE"
        case .other(let value): value
        }
    }
}
