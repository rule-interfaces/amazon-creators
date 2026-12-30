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
    public struct GetVariations: GetVariations.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonCreatorsContracts.API.Catalog.V1.GetVariations.RequestValues.CallAsFunction
            ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetVariationsResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetVariations: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Catalog.V1.GetVariations.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "catalog/v1/getVariations"
        HTTP.Body.json(AmazonCreatorsContracts.API.Catalog.V1.GetVariations.RequestValues.CallAsFunction.self)
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetVariations {
    public enum RequestValues {}
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetVariations.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("partnerTag")
        public var partnerTag: String
        public var asin: String
        public var condition: Amazon.Creators.Condition?
        @Named("currencyOfPreference")
        public var currencyOfPreference: String?
        @Named("languagesOfPreference")
        public var languagesOfPreference: [String]?
        public var properties: [String: String]?
        public var resources: [Amazon.Creators.GetVariationsResource]?
        @Named("variationCount")
        public var variationCount: Int64?
        @Named("variationPage")
        public var variationPage: Int64?

        public init(
            partnerTag: String,
            asin: String,
            condition: Amazon.Creators.Condition? = nil,
            currencyOfPreference: String? = nil,
            languagesOfPreference: [String]? = nil,
            properties: [String: String]? = nil,
            resources: [Amazon.Creators.GetVariationsResource]? = nil,
            variationCount: Int64? = nil,
            variationPage: Int64? = nil
        ) {
            self.partnerTag = partnerTag
            self.asin = asin
            self.condition = condition
            self.currencyOfPreference = currencyOfPreference
            self.languagesOfPreference = languagesOfPreference
            self.properties = properties
            self.resources = resources
            self.variationCount = variationCount
            self.variationPage = variationPage
        }
    }
}
