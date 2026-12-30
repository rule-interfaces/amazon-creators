import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleBooleanValuedAttribute: Hashable, Sendable, JSON.Coded {
        @Named("displayValue")
        public var displayValue: Bool?
        public var label: String?
        public var locale: String?

        public init(displayValue: Bool? = nil, label: String? = nil, locale: String? = nil) {
            self.displayValue = displayValue
            self.label = label
            self.locale = locale
        }
    }
}
