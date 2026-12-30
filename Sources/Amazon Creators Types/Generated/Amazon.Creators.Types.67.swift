import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferConditionV2: Hashable, Sendable, JSON.Coded {
        public var value: String?
        @Named("subCondition")
        public var subCondition: String?
        @Named("conditionNote")
        public var conditionNote: String?

        public init(value: String? = nil, subCondition: String? = nil, conditionNote: String? = nil) {
            self.value = value
            self.subCondition = subCondition
            self.conditionNote = conditionNote
        }
    }
}
