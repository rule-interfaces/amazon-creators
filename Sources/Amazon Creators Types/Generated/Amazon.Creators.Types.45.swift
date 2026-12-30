import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Classifications: Hashable, Sendable, JSON.Coded {
        public var binding: Amazon.Creators.SingleStringValuedAttribute?
        @Named("productGroup")
        public var productGroup: Amazon.Creators.SingleStringValuedAttribute?

        public init(binding: Amazon.Creators.SingleStringValuedAttribute? = nil, productGroup: Amazon.Creators.SingleStringValuedAttribute? = nil) {
            self.binding = binding
            self.productGroup = productGroup
        }
    }
}
