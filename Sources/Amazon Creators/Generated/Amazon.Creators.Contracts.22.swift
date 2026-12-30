public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog.V1 {
    public struct SearchItems: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog.V1 {
    public var searchItems: Amazon.Creators.Path.Catalog.V1.SearchItems { .init(contract: contract) }
}

extension Amazon.Creators.Path.Catalog.V1.SearchItems {
    public func callAsFunction(
        partnerTag: String,
        actor: String? = nil,
        artist: String? = nil,
        author: String? = nil,
        availability: Amazon.Creators.Availability? = nil,
        brand: String? = nil,
        browseNodeId: String? = nil,
        condition: Amazon.Creators.Condition? = nil,
        currencyOfPreference: String? = nil,
        deliveryFlags: [Amazon.Creators.DeliveryFlag]? = nil,
        itemCount: Int64? = nil,
        itemPage: Int64? = nil,
        keywords: String? = nil,
        languagesOfPreference: [String]? = nil,
        maxPrice: Double? = nil,
        minPrice: Double? = nil,
        minReviewsRating: Double? = nil,
        minSavingPercent: Double? = nil,
        properties: [String: String]? = nil,
        resources: [Amazon.Creators.SearchItemsResource]? = nil,
        searchIndex: String? = nil,
        sortBy: Amazon.Creators.SortBy? = nil,
        title: String? = nil
    ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.SearchItemsResponseContent {
        try await self.contract.catalog.v1.searchItems(
            AmazonCreatorsContracts.API.Catalog.V1.SearchItems.RequestValues.CallAsFunction(
                partnerTag: partnerTag,
                actor: actor,
                artist: artist,
                author: author,
                availability: availability,
                brand: brand,
                browseNodeId: browseNodeId,
                condition: condition,
                currencyOfPreference: currencyOfPreference,
                deliveryFlags: deliveryFlags,
                itemCount: itemCount,
                itemPage: itemPage,
                keywords: keywords,
                languagesOfPreference: languagesOfPreference,
                maxPrice: maxPrice,
                minPrice: minPrice,
                minReviewsRating: minReviewsRating,
                minSavingPercent: minSavingPercent,
                properties: properties,
                resources: resources,
                searchIndex: searchIndex,
                sortBy: sortBy,
                title: title
            )
        )
    }
}
