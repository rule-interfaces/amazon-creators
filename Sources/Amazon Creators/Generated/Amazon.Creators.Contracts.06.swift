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
    public struct SearchItems: SearchItems.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonCreatorsContracts.API.Catalog.V1.SearchItems.RequestValues.CallAsFunction
            ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.SearchItemsResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.SearchItems: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Catalog.V1.SearchItems.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "catalog/v1/searchItems"
        HTTP.Body.json(AmazonCreatorsContracts.API.Catalog.V1.SearchItems.RequestValues.CallAsFunction.self)
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.SearchItems {
    public enum RequestValues {}
}

extension AmazonCreatorsContracts.API.Catalog.V1.SearchItems.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("partnerTag")
        public var partnerTag: String
        public var actor: String?
        public var artist: String?
        public var author: String?
        public var availability: Amazon.Creators.Availability?
        public var brand: String?
        @Named("browseNodeId")
        public var browseNodeId: String?
        public var condition: Amazon.Creators.Condition?
        @Named("currencyOfPreference")
        public var currencyOfPreference: String?
        @Named("deliveryFlags")
        public var deliveryFlags: [Amazon.Creators.DeliveryFlag]?
        @Named("itemCount")
        public var itemCount: Int64?
        @Named("itemPage")
        public var itemPage: Int64?
        public var keywords: String?
        @Named("languagesOfPreference")
        public var languagesOfPreference: [String]?
        @Named("maxPrice")
        public var maxPrice: Double?
        @Named("minPrice")
        public var minPrice: Double?
        @Named("minReviewsRating")
        public var minReviewsRating: Double?
        @Named("minSavingPercent")
        public var minSavingPercent: Double?
        public var properties: [String: String]?
        public var resources: [Amazon.Creators.SearchItemsResource]?
        @Named("searchIndex")
        public var searchIndex: String?
        @Named("sortBy")
        public var sortBy: Amazon.Creators.SortBy?
        public var title: String?

        public init(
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
        ) {
            self.partnerTag = partnerTag
            self.actor = actor
            self.artist = artist
            self.author = author
            self.availability = availability
            self.brand = brand
            self.browseNodeId = browseNodeId
            self.condition = condition
            self.currencyOfPreference = currencyOfPreference
            self.deliveryFlags = deliveryFlags
            self.itemCount = itemCount
            self.itemPage = itemPage
            self.keywords = keywords
            self.languagesOfPreference = languagesOfPreference
            self.maxPrice = maxPrice
            self.minPrice = minPrice
            self.minReviewsRating = minReviewsRating
            self.minSavingPercent = minSavingPercent
            self.properties = properties
            self.resources = resources
            self.searchIndex = searchIndex
            self.sortBy = sortBy
            self.title = title
        }
    }
}
