public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rating: Hashable, Sendable, JSON.Coded {
        public var value: Double?

        public init(value: Double? = nil) {
            self.value = value
        }
    }
}
