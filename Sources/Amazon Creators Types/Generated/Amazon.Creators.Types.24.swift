import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResult: Hashable, Sendable, JSON.Coded {
        @Named("totalResultCount")
        public var totalResultCount: Double?
        @Named("searchURL")
        public var searchUrl: String?
        public var items: [Amazon.Creators.Item]?
        @Named("searchRefinements")
        public var searchRefinements: Amazon.Creators.SearchRefinements?

        public init(totalResultCount: Double? = nil, searchUrl: String? = nil, items: [Amazon.Creators.Item]? = nil, searchRefinements: Amazon.Creators.SearchRefinements? = nil) {
            self.totalResultCount = totalResultCount
            self.searchUrl = searchUrl
            self.items = items
            self.searchRefinements = searchRefinements
        }
    }
}
