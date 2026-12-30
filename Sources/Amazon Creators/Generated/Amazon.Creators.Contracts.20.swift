public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog.V1 {
    public struct GetVariations: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog.V1 {
    public var getVariations: Amazon.Creators.Path.Catalog.V1.GetVariations { .init(contract: contract) }
}

extension Amazon.Creators.Path.Catalog.V1.GetVariations {
    public func callAsFunction(
        partnerTag: String,
        asin: String,
        condition: Amazon.Creators.Condition? = nil,
        currencyOfPreference: String? = nil,
        languagesOfPreference: [String]? = nil,
        properties: [String: String]? = nil,
        resources: [Amazon.Creators.GetVariationsResource]? = nil,
        variationCount: Int64? = nil,
        variationPage: Int64? = nil
    ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetVariationsResponseContent {
        try await self.contract.catalog.v1.getVariations(
            AmazonCreatorsContracts.API.Catalog.V1.GetVariations.RequestValues.CallAsFunction(
                partnerTag: partnerTag,
                asin: asin,
                condition: condition,
                currencyOfPreference: currencyOfPreference,
                languagesOfPreference: languagesOfPreference,
                properties: properties,
                resources: resources,
                variationCount: variationCount,
                variationPage: variationPage
            )
        )
    }
}
