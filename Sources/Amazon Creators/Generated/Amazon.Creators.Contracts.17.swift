public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog.V1 {
    public struct GetBrowseNodes: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog.V1 {
    public var getBrowseNodes: Amazon.Creators.Path.Catalog.V1.GetBrowseNodes { .init(contract: contract) }
}

extension Amazon.Creators.Path.Catalog.V1.GetBrowseNodes {
    public func callAsFunction(
        partnerTag: String,
        browseNodeIds: [String],
        languagesOfPreference: [String]? = nil,
        resources: [Amazon.Creators.GetBrowseNodesResource]? = nil
    ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetBrowseNodesResponseContent {
        try await self.contract.catalog.v1.getBrowseNodes(
            AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.RequestValues.CallAsFunction(
                partnerTag: partnerTag,
                browseNodeIds: browseNodeIds,
                languagesOfPreference: languagesOfPreference,
                resources: resources
            )
        )
    }
}
