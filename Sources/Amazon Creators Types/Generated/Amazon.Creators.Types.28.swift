import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariationSummary: Hashable, Sendable, JSON.Coded {
        @Named("pageCount")
        public var pageCount: Double?
        public var price: Amazon.Creators.VariationSummaryPrice?
        @Named("variationCount")
        public var variationCount: Double?
        @Named("variationDimensions")
        public var variationDimensions: [Amazon.Creators.VariationDimension]?

        public init(pageCount: Double? = nil, price: Amazon.Creators.VariationSummaryPrice? = nil, variationCount: Double? = nil, variationDimensions: [Amazon.Creators.VariationDimension]? = nil) {
            self.pageCount = pageCount
            self.price = price
            self.variationCount = variationCount
            self.variationDimensions = variationDimensions
        }
    }
}
