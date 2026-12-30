public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemsResult: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.Creators.Item]?

        public init(items: [Amazon.Creators.Item]? = nil) {
            self.items = items
        }
    }
}
