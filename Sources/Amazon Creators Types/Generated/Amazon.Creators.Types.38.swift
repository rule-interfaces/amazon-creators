import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariationSummaryPrice: Hashable, Sendable, JSON.Coded {
        @Named("highestPrice")
        public var highestPrice: Amazon.Creators.Money?
        @Named("lowestPrice")
        public var lowestPrice: Amazon.Creators.Money?

        public init(highestPrice: Amazon.Creators.Money? = nil, lowestPrice: Amazon.Creators.Money? = nil) {
            self.highestPrice = highestPrice
            self.lowestPrice = lowestPrice
        }
    }
}
