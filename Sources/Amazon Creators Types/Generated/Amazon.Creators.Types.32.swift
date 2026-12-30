import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeInfo: Hashable, Sendable, JSON.Coded {
        @Named("browseNodes")
        public var browseNodes: [Amazon.Creators.BrowseNode]?
        @Named("websiteSalesRank")
        public var websiteSalesRank: Amazon.Creators.WebsiteSalesRank?

        public init(browseNodes: [Amazon.Creators.BrowseNode]? = nil, websiteSalesRank: Amazon.Creators.WebsiteSalesRank? = nil) {
            self.browseNodes = browseNodes
            self.websiteSalesRank = websiteSalesRank
        }
    }
}
