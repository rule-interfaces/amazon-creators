public import Amazon_Creators_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonCreatorsContracts.API.Reports.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetReport: GetReport.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonCreatorsContracts.API.Reports.V1.GetReport.RequestValues.CallAsFunction
            ) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetReportResponseContent
        }
    }
}

extension AmazonCreatorsContracts.API.Reports.V1.GetReport: HTTP.Interface {}

extension AmazonCreatorsContracts.API.Reports.V1.GetReport.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "reports/v1/getReport"
        HTTP.Body.json(AmazonCreatorsContracts.API.Reports.V1.GetReport.RequestValues.CallAsFunction.self)
    }
}

extension AmazonCreatorsContracts.API.Reports.V1.GetReport {
    public enum RequestValues {}
}

extension AmazonCreatorsContracts.API.Reports.V1.GetReport.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filename: String
        @Named("reportType")
        public var reportType: Amazon.Creators.ReportType?

        public init(filename: String, reportType: Amazon.Creators.ReportType? = nil) {
            self.filename = filename
            self.reportType = reportType
        }
    }
}
