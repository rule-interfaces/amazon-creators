public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByLineInfo: Hashable, Sendable, JSON.Coded {
        public var brand: Amazon.Creators.SingleStringValuedAttribute?
        public var contributors: [Amazon.Creators.Contributor]?
        public var manufacturer: Amazon.Creators.SingleStringValuedAttribute?

        public init(brand: Amazon.Creators.SingleStringValuedAttribute? = nil, contributors: [Amazon.Creators.Contributor]? = nil, manufacturer: Amazon.Creators.SingleStringValuedAttribute? = nil) {
            self.brand = brand
            self.contributors = contributors
            self.manufacturer = manufacturer
        }
    }
}
