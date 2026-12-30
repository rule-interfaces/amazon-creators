public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DimensionBasedAttribute: Hashable, Sendable, JSON.Coded {
        public var height: Amazon.Creators.UnitBasedAttribute?
        public var length: Amazon.Creators.UnitBasedAttribute?
        public var weight: Amazon.Creators.UnitBasedAttribute?
        public var width: Amazon.Creators.UnitBasedAttribute?

        public init(
            height: Amazon.Creators.UnitBasedAttribute? = nil,
            length: Amazon.Creators.UnitBasedAttribute? = nil,
            weight: Amazon.Creators.UnitBasedAttribute? = nil,
            width: Amazon.Creators.UnitBasedAttribute? = nil
        ) {
            self.height = height
            self.length = length
            self.weight = weight
            self.width = width
        }
    }
}
