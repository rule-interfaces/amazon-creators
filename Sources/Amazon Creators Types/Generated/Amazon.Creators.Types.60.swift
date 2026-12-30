import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Languages: Hashable, Sendable, JSON.Coded {
        @Named("displayValues")
        public var displayValues: [Amazon.Creators.LanguageType]?
        public var label: String?
        public var locale: String?

        public init(displayValues: [Amazon.Creators.LanguageType]? = nil, label: String? = nil, locale: String? = nil) {
            self.displayValues = displayValues
            self.label = label
            self.locale = locale
        }
    }
}
