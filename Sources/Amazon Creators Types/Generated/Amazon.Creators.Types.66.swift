import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferAvailabilityV2: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("maxOrderQuantity")
        public var maxOrderQuantity: Double?
        @Named("minOrderQuantity")
        public var minOrderQuantity: Double?
        public var type: String?

        public init(message: String? = nil, maxOrderQuantity: Double? = nil, minOrderQuantity: Double? = nil, type: String? = nil) {
            self.message = message
            self.maxOrderQuantity = maxOrderQuantity
            self.minOrderQuantity = minOrderQuantity
            self.type = type
        }
    }
}
