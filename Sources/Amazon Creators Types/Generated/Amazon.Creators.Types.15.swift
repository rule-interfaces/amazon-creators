import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchItemsResponseContent: Hashable, Sendable, JSON.Coded {
        @Named("searchResult")
        public var searchResult: Amazon.Creators.SearchResult?
        public var errors: [Amazon.Creators.ErrorData]?

        public init(searchResult: Amazon.Creators.SearchResult? = nil, errors: [Amazon.Creators.ErrorData]? = nil) {
            self.searchResult = searchResult
            self.errors = errors
        }
    }
}
