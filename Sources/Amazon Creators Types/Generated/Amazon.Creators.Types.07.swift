import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemsResponseContent: Hashable, Sendable, JSON.Coded {
        @Named("itemsResult")
        public var itemsResult: Amazon.Creators.ItemsResult?
        public var errors: [Amazon.Creators.ErrorData]?

        public init(itemsResult: Amazon.Creators.ItemsResult? = nil, errors: [Amazon.Creators.ErrorData]? = nil) {
            self.itemsResult = itemsResult
            self.errors = errors
        }
    }
}
