public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GTINAttribute: Hashable, Sendable, JSON.Coded {
        @Named("displayValues")
        public var displayValues: [Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>]?
        public var label: String?
        public var locale: String?

        public init(displayValues: [Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>]? = nil, label: String? = nil, locale: String? = nil) {
            self.displayValues = displayValues
            self.label = label
            self.locale = locale
        }
    }
}
