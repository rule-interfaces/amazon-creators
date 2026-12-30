public import Amazon_Creators_Types

extension Amazon.Creators.Path.Reports.V1 {
    public struct GetReport: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Reports.V1 {
    public var getReport: Amazon.Creators.Path.Reports.V1.GetReport { .init(contract: contract) }
}

extension Amazon.Creators.Path.Reports.V1.GetReport {
    public func callAsFunction(filename: String, reportType: Amazon.Creators.ReportType? = nil) async throws(Amazon.Creators.Failure) -> Amazon.Creators.GetReportResponseContent {
        try await self.contract.reports.v1.getReport(AmazonCreatorsContracts.API.Reports.V1.GetReport.RequestValues.CallAsFunction(filename: filename, reportType: reportType))
    }
}
