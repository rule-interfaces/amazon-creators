public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonCreatorsContracts.API.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var getReport: AmazonCreatorsContracts.API.Reports.V1.GetReport { get }
            var listReports: AmazonCreatorsContracts.API.Reports.V1.ListReports { get }
        }
    }
}

extension AmazonCreatorsContracts.API.Reports.V1: HTTP.Interface {}
