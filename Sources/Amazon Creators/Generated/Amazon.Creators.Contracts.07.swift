public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonCreatorsContracts.API.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var getBrowseNodes: AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes { get }
            var getFeed: AmazonCreatorsContracts.API.Catalog.V1.GetFeed { get }
            var getItems: AmazonCreatorsContracts.API.Catalog.V1.GetItems { get }
            var getVariations: AmazonCreatorsContracts.API.Catalog.V1.GetVariations { get }
            var listFeeds: AmazonCreatorsContracts.API.Catalog.V1.ListFeeds { get }
            var searchItems: AmazonCreatorsContracts.API.Catalog.V1.SearchItems { get }
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog.V1: HTTP.Interface {}
