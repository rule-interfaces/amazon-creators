import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportMetadata: Hashable, Sendable, JSON.Coded {
        public var filename: String
        public var md5: String
        public var size: Double
        @Named("lastModified")
        public var lastModified: String
        @Named("reportType")
        public var reportType: Amazon.Creators.ReportType?

        public init(filename: String, md5: String, size: Double, lastModified: String, reportType: Amazon.Creators.ReportType? = nil) {
            self.filename = filename
            self.md5 = md5
            self.size = size
            self.lastModified = lastModified
            self.reportType = reportType
        }
    }
}
