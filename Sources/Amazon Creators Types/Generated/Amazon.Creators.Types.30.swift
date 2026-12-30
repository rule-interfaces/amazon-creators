import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeAncestor: Hashable, Sendable, JSON.Coded {
        public var ancestor: Amazon.Creators.Indirect<Amazon.Creators.BrowseNodeAncestor>?
        @Named("contextFreeName")
        public var contextFreeName: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?

        public init(ancestor: Amazon.Creators.Indirect<Amazon.Creators.BrowseNodeAncestor>? = nil, contextFreeName: String? = nil, displayName: String? = nil, id: String? = nil) {
            self.ancestor = ancestor
            self.contextFreeName = contextFreeName
            self.displayName = displayName
            self.id = id
        }
    }
}
