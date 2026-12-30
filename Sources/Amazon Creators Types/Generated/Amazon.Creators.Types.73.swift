import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageType: Hashable, Sendable, JSON.Coded {
        @Named("displayValue")
        public var displayValue: String?
        public var type: String?

        public init(displayValue: String? = nil, type: String? = nil) {
            self.displayValue = displayValue
            self.type = type
        }
    }
}
