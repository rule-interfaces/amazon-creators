public import Amazon_Creators_Types

extension Amazon.Creators.Path.Reports.V1 {
    public struct ListReports: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Reports.V1 {
    public var listReports: Amazon.Creators.Path.Reports.V1.ListReports { .init(contract: contract) }
}

extension Amazon.Creators.Path.Reports.V1.ListReports {
    public func callAsFunction() async throws(Amazon.Creators.Failure) -> Amazon.Creators.ListReportsResponseContent { try await self.contract.reports.v1.listReports() }
}
