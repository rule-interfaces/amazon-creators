import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNode: Hashable, Sendable, JSON.Coded {
        public var ancestor: Amazon.Creators.BrowseNodeAncestor?
        public var children: [Amazon.Creators.BrowseNodeChild]?
        @Named("contextFreeName")
        public var contextFreeName: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("isRoot")
        public var isRoot: Bool?
        @Named("salesRank")
        public var salesRank: Double?

        public init(
            ancestor: Amazon.Creators.BrowseNodeAncestor? = nil,
            children: [Amazon.Creators.BrowseNodeChild]? = nil,
            contextFreeName: String? = nil,
            displayName: String? = nil,
            id: String? = nil,
            isRoot: Bool? = nil,
            salesRank: Double? = nil
        ) {
            self.ancestor = ancestor
            self.children = children
            self.contextFreeName = contextFreeName
            self.displayName = displayName
            self.id = id
            self.isRoot = isRoot
            self.salesRank = salesRank
        }
    }
}
