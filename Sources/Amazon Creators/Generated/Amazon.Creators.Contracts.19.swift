public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog.V1 {
    public struct GetItems: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog.V1 {
    public var getItems: Amazon.Creators.Path.Catalog.V1.GetItems { .init(contract: contract) }
}

extension Amazon.Creators.Path.Catalog.V1.GetItems {
    public func callAsFunction(
        partnerTag: String,
        itemIds: [String],
        condition: Amazon.Creators.Condition? = nil,
        currencyOfPreference: String? = nil,
        languagesOfPreference: [String]? = nil,
        properties: [String: String]? = nil,
        resources: [Amazon.Creators.GetItemsResource]? = nil
    ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetItemsResponseContent {
        try await self.contract.catalog.v1.getItems(
            AmazonCreatorsContracts.API.Catalog.V1.GetItems.RequestValues.CallAsFunction(
                partnerTag: partnerTag,
                itemIds: itemIds,
                condition: condition,
                currencyOfPreference: currencyOfPreference,
                languagesOfPreference: languagesOfPreference,
                properties: properties,
                resources: resources
            )
        )
    }
}
