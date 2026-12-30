import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        @Named("browseNodeInfo")
        public var browseNodeInfo: Amazon.Creators.BrowseNodeInfo?
        @Named("customerReviews")
        public var customerReviews: Amazon.Creators.CustomerReviews?
        @Named("detailPageURL")
        public var detailPageUrl: String?
        public var images: Amazon.Creators.Images?
        @Named("itemInfo")
        public var itemInfo: Amazon.Creators.ItemInfo?
        @Named("offersV2")
        public var offersV2: Amazon.Creators.OffersV2?
        @Named("parentASIN")
        public var parentAsin: String?
        public var score: Double?
        @Named("variationAttributes")
        public var variationAttributes: [Amazon.Creators.VariationAttribute]?

        @inline(never)
        public init(
            asin: String? = nil,
            browseNodeInfo: Amazon.Creators.BrowseNodeInfo? = nil,
            customerReviews: Amazon.Creators.CustomerReviews? = nil,
            detailPageUrl: String? = nil,
            images: Amazon.Creators.Images? = nil,
            itemInfo: Amazon.Creators.ItemInfo? = nil,
            offersV2: Amazon.Creators.OffersV2? = nil,
            parentAsin: String? = nil,
            score: Double? = nil,
            variationAttributes: [Amazon.Creators.VariationAttribute]? = nil
        ) {
            self.asin = asin
            self.browseNodeInfo = browseNodeInfo
            self.customerReviews = customerReviews
            self.detailPageUrl = detailPageUrl
            self.images = images
            self.itemInfo = itemInfo
            self.offersV2 = offersV2
            self.parentAsin = parentAsin
            self.score = score
            self.variationAttributes = variationAttributes
        }
    }
}
