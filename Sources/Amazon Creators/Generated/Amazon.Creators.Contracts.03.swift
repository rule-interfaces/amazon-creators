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
    public struct GetItems: GetItems.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonCreatorsContracts.API.Catalog.V1.GetItems.RequestValues.CallAsFunction
            ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetItemsResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetItems: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Catalog.V1.GetItems.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "catalog/v1/getItems"
        HTTP.Body.json(AmazonCreatorsContracts.API.Catalog.V1.GetItems.RequestValues.CallAsFunction.self)
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetItems {
    public enum RequestValues {}
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetItems.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("partnerTag")
        public var partnerTag: String
        @Named("itemIds")
        public var itemIds: [String]
        public var condition: Amazon.Creators.Condition?
        @Named("currencyOfPreference")
        public var currencyOfPreference: String?
        @Named("languagesOfPreference")
        public var languagesOfPreference: [String]?
        public var properties: [String: String]?
        public var resources: [Amazon.Creators.GetItemsResource]?

        public init(
            partnerTag: String,
            itemIds: [String],
            condition: Amazon.Creators.Condition? = nil,
            currencyOfPreference: String? = nil,
            languagesOfPreference: [String]? = nil,
            properties: [String: String]? = nil,
            resources: [Amazon.Creators.GetItemsResource]? = nil
        ) {
            self.partnerTag = partnerTag
            self.itemIds = itemIds
            self.condition = condition
            self.currencyOfPreference = currencyOfPreference
            self.languagesOfPreference = languagesOfPreference
            self.properties = properties
            self.resources = resources
        }
    }
}
