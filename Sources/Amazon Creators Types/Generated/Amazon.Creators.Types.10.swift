public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFeedsResponseContent: Hashable, Sendable, JSON.Coded {
        public var feeds: [Amazon.Creators.Feed]?

        public init(feeds: [Amazon.Creators.Feed]? = nil) {
            self.feeds = feeds
        }
    }
}
