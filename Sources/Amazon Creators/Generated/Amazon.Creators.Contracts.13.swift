public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonCreatorsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var catalog: AmazonCreatorsContracts.API.Catalog { get }
            var reports: AmazonCreatorsContracts.API.Reports { get }
        }
    }
}

extension AmazonCreatorsContracts.API: HTTP.Interface {}
