import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feed: Hashable, Sendable, JSON.Coded {
        @Named("feedName")
        public var feedName: String
        public var size: Double
        public var md5: String
        @Named("lastUpdated")
        public var lastUpdated: String
        @Named("feedType")
        public var feedType: Amazon.Creators.FeedType?

        public init(feedName: String, size: Double, md5: String, lastUpdated: String, feedType: Amazon.Creators.FeedType? = nil) {
            self.feedName = feedName
            self.size = size
            self.md5 = md5
            self.lastUpdated = lastUpdated
            self.feedType = feedType
        }
    }
}
