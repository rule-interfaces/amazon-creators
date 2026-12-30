import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductInfo: Hashable, Sendable, JSON.Coded {
        public var color: Amazon.Creators.SingleStringValuedAttribute?
        @Named("isAdultProduct")
        public var isAdultProduct: Amazon.Creators.SingleBooleanValuedAttribute?
        @Named("itemDimensions")
        public var itemDimensions: Amazon.Creators.DimensionBasedAttribute?
        @Named("releaseDate")
        public var releaseDate: Amazon.Creators.SingleStringValuedAttribute?
        public var size: Amazon.Creators.SingleStringValuedAttribute?
        @Named("unitCount")
        public var unitCount: Amazon.Creators.SingleIntegerValuedAttribute?

        public init(
            color: Amazon.Creators.SingleStringValuedAttribute? = nil,
            isAdultProduct: Amazon.Creators.SingleBooleanValuedAttribute? = nil,
            itemDimensions: Amazon.Creators.DimensionBasedAttribute? = nil,
            releaseDate: Amazon.Creators.SingleStringValuedAttribute? = nil,
            size: Amazon.Creators.SingleStringValuedAttribute? = nil,
            unitCount: Amazon.Creators.SingleIntegerValuedAttribute? = nil
        ) {
            self.color = color
            self.isAdultProduct = isAdultProduct
            self.itemDimensions = itemDimensions
            self.releaseDate = releaseDate
            self.size = size
            self.unitCount = unitCount
        }
    }
}
