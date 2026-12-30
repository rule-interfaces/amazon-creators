public import Amazon_Creators_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonCreatorsContracts.API.Catalog.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListFeeds: ListFeeds.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Amazon.Creators.Failure) -> Amazon.Creators.ListFeedsResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.ListFeeds: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Catalog.V1.ListFeeds.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "catalog/v1/listFeeds"
    }
}
