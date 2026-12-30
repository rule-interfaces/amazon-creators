public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageSize: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var height: Double?
        public var width: Double?

        public init(url: String? = nil, height: Double? = nil, width: Double? = nil) {
            self.url = url
            self.height = height
            self.width = width
        }
    }
}
