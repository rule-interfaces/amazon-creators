import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariationDimension: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var locale: String?
        public var name: String?
        public var values: [String]?

        public init(displayName: String? = nil, locale: String? = nil, name: String? = nil, values: [String]? = nil) {
            self.displayName = displayName
            self.locale = locale
            self.name = name
            self.values = values
        }
    }
}
