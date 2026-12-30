public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferSavings: Hashable, Sendable, JSON.Coded {
        public var money: Amazon.Creators.Money?
        public var percentage: Double?

        public init(money: Amazon.Creators.Money? = nil, percentage: Double? = nil) {
            self.money = money
            self.percentage = percentage
        }
    }
}
