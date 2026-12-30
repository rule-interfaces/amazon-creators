public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonCreatorsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var v1: AmazonCreatorsContracts.API.Reports.V1 { get }
        }
    }
}

extension AmazonCreatorsContracts.API.Reports: HTTP.Interface {}
