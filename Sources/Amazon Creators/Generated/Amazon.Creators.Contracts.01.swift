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
    public struct GetBrowseNodes: GetBrowseNodes.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.RequestValues.CallAsFunction
            ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetBrowseNodesResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "catalog/v1/getBrowseNodes"
        HTTP.Body.json(AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.RequestValues.CallAsFunction.self)
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes {
    public enum RequestValues {}
}

extension AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("partnerTag")
        public var partnerTag: String
        @Named("browseNodeIds")
        public var browseNodeIds: [String]
        @Named("languagesOfPreference")
        public var languagesOfPreference: [String]?
        public var resources: [Amazon.Creators.GetBrowseNodesResource]?

        public init(partnerTag: String, browseNodeIds: [String], languagesOfPreference: [String]? = nil, resources: [Amazon.Creators.GetBrowseNodesResource]? = nil) {
            self.partnerTag = partnerTag
            self.browseNodeIds = browseNodeIds
            self.languagesOfPreference = languagesOfPreference
            self.resources = resources
        }
    }
}
