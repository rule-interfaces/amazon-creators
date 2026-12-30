import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManufactureInfo: Hashable, Sendable, JSON.Coded {
        @Named("itemPartNumber")
        public var itemPartNumber: Amazon.Creators.SingleStringValuedAttribute?
        public var model: Amazon.Creators.SingleStringValuedAttribute?
        public var warranty: Amazon.Creators.SingleStringValuedAttribute?

        public init(
            itemPartNumber: Amazon.Creators.SingleStringValuedAttribute? = nil,
            model: Amazon.Creators.SingleStringValuedAttribute? = nil,
            warranty: Amazon.Creators.SingleStringValuedAttribute? = nil
        ) {
            self.itemPartNumber = itemPartNumber
            self.model = model
            self.warranty = warranty
        }
    }
}
