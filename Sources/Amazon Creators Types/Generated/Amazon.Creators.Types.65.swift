import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInPrice: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal?
        public var currency: String?
        @Named("displayAmount")
        public var displayAmount: String?

        public init(amount: JSON.Decimal? = nil, currency: String? = nil, displayAmount: String? = nil) {
            self.amount = amount
            self.currency = currency
            self.displayAmount = displayAmount
        }
    }
}
