public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog.V1 {
    public struct GetFeed: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog.V1 {
    public var getFeed: Amazon.Creators.Path.Catalog.V1.GetFeed { .init(contract: contract) }
}

extension Amazon.Creators.Path.Catalog.V1.GetFeed {
    public func callAsFunction(feedName: String, feedType: Amazon.Creators.FeedType? = nil) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetFeedResponseContent {
        try await self.contract.catalog.v1.getFeed(AmazonCreatorsContracts.API.Catalog.V1.GetFeed.RequestValues.CallAsFunction(feedName: feedName, feedType: feedType))
    }
}
