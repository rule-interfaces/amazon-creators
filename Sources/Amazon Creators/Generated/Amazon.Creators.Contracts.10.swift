public import Amazon_Creators_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonCreatorsContracts.API.Reports.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListReports: ListReports.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Amazon.Creators.Failure) -> Amazon.Creators.ListReportsResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Reports.V1.ListReports: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Reports.V1.ListReports.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "reports/v1/listReports"
    }
}
