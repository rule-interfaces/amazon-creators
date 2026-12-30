public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonCreatorsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var v1: AmazonCreatorsContracts.API.Catalog.V1 { get }
        }
    }
}

extension AmazonCreatorsContracts.API.Catalog: HTTP.Interface {}
