public import Amazon_Creators_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonCreatorsContracts.API.Catalog.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetFeed: GetFeed.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AmazonCreatorsContracts.API.Catalog.V1.GetFeed.RequestValues.CallAsFunction) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetFeedResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetFeed: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Catalog.V1.GetFeed.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "catalog/v1/getFeed"
        HTTP.Body.json(AmazonCreatorsContracts.API.Catalog.V1.GetFeed.RequestValues.CallAsFunction.self)
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetFeed {
    public enum RequestValues {}
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetFeed.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("feedName")
        public var feedName: String
        @Named("feedType")
        public var feedType: Amazon.Creators.FeedType?

        public init(feedName: String, feedType: Amazon.Creators.FeedType? = nil) {
            self.feedName = feedName
            self.feedType = feedType
        }
    }
}
