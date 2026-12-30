import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInfo: Hashable, Sendable, JSON.Coded {
        @Named("byLineInfo")
        public var byLineInfo: Amazon.Creators.ByLineInfo?
        public var classifications: Amazon.Creators.Classifications?
        @Named("contentInfo")
        public var contentInfo: Amazon.Creators.ContentInfo?
        @Named("contentRating")
        public var contentRating: Amazon.Creators.ContentRating?
        @Named("externalIds")
        public var externalIds: Amazon.Creators.ExternalIds?
        public var features: Amazon.Creators.MultiValuedAttribute?
        @Named("manufactureInfo")
        public var manufactureInfo: Amazon.Creators.ManufactureInfo?
        @Named("productInfo")
        public var productInfo: Amazon.Creators.ProductInfo?
        @Named("technicalInfo")
        public var technicalInfo: Amazon.Creators.TechnicalInfo?
        public var title: Amazon.Creators.SingleStringValuedAttribute?
        @Named("tradeInInfo")
        public var tradeInInfo: Amazon.Creators.TradeInInfo?

        @inline(never)
        public init(
            byLineInfo: Amazon.Creators.ByLineInfo? = nil,
            classifications: Amazon.Creators.Classifications? = nil,
            contentInfo: Amazon.Creators.ContentInfo? = nil,
            contentRating: Amazon.Creators.ContentRating? = nil,
            externalIds: Amazon.Creators.ExternalIds? = nil,
            features: Amazon.Creators.MultiValuedAttribute? = nil,
            manufactureInfo: Amazon.Creators.ManufactureInfo? = nil,
            productInfo: Amazon.Creators.ProductInfo? = nil,
            technicalInfo: Amazon.Creators.TechnicalInfo? = nil,
            title: Amazon.Creators.SingleStringValuedAttribute? = nil,
            tradeInInfo: Amazon.Creators.TradeInInfo? = nil
        ) {
            self.byLineInfo = byLineInfo
            self.classifications = classifications
            self.contentInfo = contentInfo
            self.contentRating = contentRating
            self.externalIds = externalIds
            self.features = features
            self.manufactureInfo = manufactureInfo
            self.productInfo = productInfo
            self.technicalInfo = technicalInfo
            self.title = title
            self.tradeInInfo = tradeInInfo
        }
    }
}
