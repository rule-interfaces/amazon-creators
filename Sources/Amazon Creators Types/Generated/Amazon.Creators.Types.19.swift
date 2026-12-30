import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodesResult: Hashable, Sendable, JSON.Coded {
        @Named("browseNodes")
        public var browseNodes: [Amazon.Creators.BrowseNode]?

        public init(browseNodes: [Amazon.Creators.BrowseNode]? = nil) {
            self.browseNodes = browseNodes
        }
    }
}
