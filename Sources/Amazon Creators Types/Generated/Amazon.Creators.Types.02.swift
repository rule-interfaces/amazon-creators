import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBrowseNodesResponseContent: Hashable, Sendable, JSON.Coded {
        @Named("browseNodesResult")
        public var browseNodesResult: Amazon.Creators.BrowseNodesResult?
        public var errors: [Amazon.Creators.ErrorData]?

        public init(browseNodesResult: Amazon.Creators.BrowseNodesResult? = nil, errors: [Amazon.Creators.ErrorData]? = nil) {
            self.browseNodesResult = browseNodesResult
            self.errors = errors
        }
    }
}
