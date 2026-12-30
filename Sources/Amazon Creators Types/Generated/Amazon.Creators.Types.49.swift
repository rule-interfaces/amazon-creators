import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiValuedAttribute: Hashable, Sendable, JSON.Coded {
        @Named("displayValues")
        public var displayValues: [String]?
        public var label: String?
        public var locale: String?

        public init(displayValues: [String]? = nil, label: String? = nil, locale: String? = nil) {
            self.displayValues = displayValues
            self.label = label
            self.locale = locale
        }
    }
}
