import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariationsResult: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.Creators.Item]?
        @Named("variationSummary")
        public var variationSummary: Amazon.Creators.VariationSummary?

        public init(items: [Amazon.Creators.Item]? = nil, variationSummary: Amazon.Creators.VariationSummary? = nil) {
            self.items = items
            self.variationSummary = variationSummary
        }
    }
}
