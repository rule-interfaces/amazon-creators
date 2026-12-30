public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog.V1 {
    public struct ListFeeds: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog.V1 {
    public var listFeeds: Amazon.Creators.Path.Catalog.V1.ListFeeds { .init(contract: contract) }
}

extension Amazon.Creators.Path.Catalog.V1.ListFeeds {
    public func callAsFunction() async throws(Amazon.Creators.Failure) -> Amazon.Creators.ListFeedsResponseContent { try await self.contract.catalog.v1.listFeeds() }
}
