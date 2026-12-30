import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVariationsResponseContent: Hashable, Sendable, JSON.Coded {
        @Named("variationsResult")
        public var variationsResult: Amazon.Creators.VariationsResult?
        public var errors: [Amazon.Creators.ErrorData]?

        public init(variationsResult: Amazon.Creators.VariationsResult? = nil, errors: [Amazon.Creators.ErrorData]? = nil) {
            self.variationsResult = variationsResult
            self.errors = errors
        }
    }
}
