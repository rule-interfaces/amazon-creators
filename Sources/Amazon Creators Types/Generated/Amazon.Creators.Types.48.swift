public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalIds: Hashable, Sendable, JSON.Coded {
        public var eans: Amazon.Creators.GTINAttribute?
        public var isbns: Amazon.Creators.GTINAttribute?
        public var upcs: Amazon.Creators.GTINAttribute?

        public init(eans: Amazon.Creators.GTINAttribute? = nil, isbns: Amazon.Creators.GTINAttribute? = nil, upcs: Amazon.Creators.GTINAttribute? = nil) {
            self.eans = eans
            self.isbns = isbns
            self.upcs = upcs
        }
    }
}
