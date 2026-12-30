import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebsiteSalesRank: Hashable, Sendable, JSON.Coded {
        @Named("contextFreeName")
        public var contextFreeName: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("salesRank")
        public var salesRank: Double?

        public init(contextFreeName: String? = nil, displayName: String? = nil, id: String? = nil, salesRank: Double? = nil) {
            self.contextFreeName = contextFreeName
            self.displayName = displayName
            self.id = id
            self.salesRank = salesRank
        }
    }
}
