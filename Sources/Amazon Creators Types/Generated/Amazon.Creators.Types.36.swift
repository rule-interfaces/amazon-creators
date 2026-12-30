public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OffersV2: Hashable, Sendable, JSON.Coded {
        public var listings: [Amazon.Creators.OfferListingV2]?

        public init(listings: [Amazon.Creators.OfferListingV2]? = nil) {
            self.listings = listings
        }
    }
}
