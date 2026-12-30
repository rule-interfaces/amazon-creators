import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInInfo: Hashable, Sendable, JSON.Coded {
        @Named("isEligibleForTradeIn")
        public var isEligibleForTradeIn: Bool?
        public var price: Amazon.Creators.TradeInPrice?

        public init(isEligibleForTradeIn: Bool? = nil, price: Amazon.Creators.TradeInPrice? = nil) {
            self.isEligibleForTradeIn = isEligibleForTradeIn
            self.price = price
        }
    }
}
