import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleIntegerValuedAttribute: Hashable, Sendable, JSON.Coded {
        @Named("displayValue")
        public var displayValue: Double?
        public var label: String?
        public var locale: String?

        public init(displayValue: Double? = nil, label: String? = nil, locale: String? = nil) {
            self.displayValue = displayValue
            self.label = label
            self.locale = locale
        }
    }
}
