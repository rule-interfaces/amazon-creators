import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferListingV2: Hashable, Sendable, JSON.Coded {
        public var availability: Amazon.Creators.OfferAvailabilityV2?
        public var condition: Amazon.Creators.OfferConditionV2?
        @Named("dealDetails")
        public var dealDetails: Amazon.Creators.DealDetails?
        @Named("isBuyBoxWinner")
        public var isBuyBoxWinner: Bool?
        @Named("loyaltyPoints")
        public var loyaltyPoints: Amazon.Creators.OfferLoyaltyPointsV2?
        @Named("merchantInfo")
        public var merchantInfo: Amazon.Creators.OfferMerchantInfoV2?
        public var price: Amazon.Creators.OfferPriceV2?
        public var type: Amazon.Creators.OfferType?
        @Named("violatesMAP")
        public var violatesMap: Bool?

        public init(
            availability: Amazon.Creators.OfferAvailabilityV2? = nil,
            condition: Amazon.Creators.OfferConditionV2? = nil,
            dealDetails: Amazon.Creators.DealDetails? = nil,
            isBuyBoxWinner: Bool? = nil,
            loyaltyPoints: Amazon.Creators.OfferLoyaltyPointsV2? = nil,
            merchantInfo: Amazon.Creators.OfferMerchantInfoV2? = nil,
            price: Amazon.Creators.OfferPriceV2? = nil,
            type: Amazon.Creators.OfferType? = nil,
            violatesMap: Bool? = nil
        ) {
            self.availability = availability
            self.condition = condition
            self.dealDetails = dealDetails
            self.isBuyBoxWinner = isBuyBoxWinner
            self.loyaltyPoints = loyaltyPoints
            self.merchantInfo = merchantInfo
            self.price = price
            self.type = type
            self.violatesMap = violatesMap
        }
    }
}
