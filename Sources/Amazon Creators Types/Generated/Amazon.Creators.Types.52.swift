import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TechnicalInfo: Hashable, Sendable, JSON.Coded {
        @Named("energyEfficiencyClass")
        public var energyEfficiencyClass: Amazon.Creators.SingleStringValuedAttribute?
        public var formats: Amazon.Creators.MultiValuedAttribute?

        public init(energyEfficiencyClass: Amazon.Creators.SingleStringValuedAttribute? = nil, formats: Amazon.Creators.MultiValuedAttribute? = nil) {
            self.energyEfficiencyClass = energyEfficiencyClass
            self.formats = formats
        }
    }
}
