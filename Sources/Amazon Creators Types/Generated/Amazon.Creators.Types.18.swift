public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReportsResponseContent: Hashable, Sendable, JSON.Coded {
        public var reports: [Amazon.Creators.ReportMetadata]

        public init(reports: [Amazon.Creators.ReportMetadata]) {
            self.reports = reports
        }
    }
}
