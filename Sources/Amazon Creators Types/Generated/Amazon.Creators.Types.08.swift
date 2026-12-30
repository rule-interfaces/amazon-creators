public import JSON

extension Amazon.Creators {
    public enum GetVariationsResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browseNodeInfoBrowseNodes
        case browseNodeInfoBrowseNodesAncestor
        case browseNodeInfoBrowseNodesSalesRank
        case browseNodeInfoWebsiteSalesRank
        case customerReviewsCount
        case customerReviewsStarRating
        case imagesPrimarySmall
        case imagesPrimaryMedium
        case imagesPrimaryLarge
        case imagesPrimaryHighRes
        case imagesVariantsSmall
        case imagesVariantsMedium
        case imagesVariantsLarge
        case imagesVariantsHighRes
        case itemInfoByLineInfo
        case itemInfoContentInfo
        case itemInfoContentRating
        case itemInfoClassifications
        case itemInfoExternalIds
        case itemInfoFeatures
        case itemInfoManufactureInfo
        case itemInfoProductInfo
        case itemInfoTechnicalInfo
        case itemInfoTitle
        case itemInfoTradeInInfo
        case parentAsin
        case offersV2ListingsAvailability
        case offersV2ListingsCondition
        case offersV2ListingsDealDetails
        case offersV2ListingsIsBuyBoxWinner
        case offersV2ListingsLoyaltyPoints
        case offersV2ListingsMerchantInfo
        case offersV2ListingsPrice
        case offersV2ListingsType
        case variationSummaryPriceHighestPrice
        case variationSummaryPriceLowestPrice
        case variationSummaryVariationDimension
        case other(String)
    }
}

extension Amazon.Creators.GetVariationsResource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browseNodeInfo.browseNodes": .browseNodeInfoBrowseNodes
            case "browseNodeInfo.browseNodes.ancestor": .browseNodeInfoBrowseNodesAncestor
            case "browseNodeInfo.browseNodes.salesRank": .browseNodeInfoBrowseNodesSalesRank
            case "browseNodeInfo.websiteSalesRank": .browseNodeInfoWebsiteSalesRank
            case "customerReviews.count": .customerReviewsCount
            case "customerReviews.starRating": .customerReviewsStarRating
            case "images.primary.small": .imagesPrimarySmall
            case "images.primary.medium": .imagesPrimaryMedium
            case "images.primary.large": .imagesPrimaryLarge
            case "images.primary.highRes": .imagesPrimaryHighRes
            case "images.variants.small": .imagesVariantsSmall
            case "images.variants.medium": .imagesVariantsMedium
            case "images.variants.large": .imagesVariantsLarge
            case "images.variants.highRes": .imagesVariantsHighRes
            case "itemInfo.byLineInfo": .itemInfoByLineInfo
            case "itemInfo.contentInfo": .itemInfoContentInfo
            case "itemInfo.contentRating": .itemInfoContentRating
            case "itemInfo.classifications": .itemInfoClassifications
            case "itemInfo.externalIds": .itemInfoExternalIds
            case "itemInfo.features": .itemInfoFeatures
            case "itemInfo.manufactureInfo": .itemInfoManufactureInfo
            case "itemInfo.productInfo": .itemInfoProductInfo
            case "itemInfo.technicalInfo": .itemInfoTechnicalInfo
            case "itemInfo.title": .itemInfoTitle
            case "itemInfo.tradeInInfo": .itemInfoTradeInInfo
            case "parentASIN": .parentAsin
            case "offersV2.listings.availability": .offersV2ListingsAvailability
            case "offersV2.listings.condition": .offersV2ListingsCondition
            case "offersV2.listings.dealDetails": .offersV2ListingsDealDetails
            case "offersV2.listings.isBuyBoxWinner": .offersV2ListingsIsBuyBoxWinner
            case "offersV2.listings.loyaltyPoints": .offersV2ListingsLoyaltyPoints
            case "offersV2.listings.merchantInfo": .offersV2ListingsMerchantInfo
            case "offersV2.listings.price": .offersV2ListingsPrice
            case "offersV2.listings.type": .offersV2ListingsType
            case "variationSummary.price.highestPrice": .variationSummaryPriceHighestPrice
            case "variationSummary.price.lowestPrice": .variationSummaryPriceLowestPrice
            case "variationSummary.variationDimension": .variationSummaryVariationDimension
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browseNodeInfoBrowseNodes: "browseNodeInfo.browseNodes"
        case .browseNodeInfoBrowseNodesAncestor: "browseNodeInfo.browseNodes.ancestor"
        case .browseNodeInfoBrowseNodesSalesRank: "browseNodeInfo.browseNodes.salesRank"
        case .browseNodeInfoWebsiteSalesRank: "browseNodeInfo.websiteSalesRank"
        case .customerReviewsCount: "customerReviews.count"
        case .customerReviewsStarRating: "customerReviews.starRating"
        case .imagesPrimarySmall: "images.primary.small"
        case .imagesPrimaryMedium: "images.primary.medium"
        case .imagesPrimaryLarge: "images.primary.large"
        case .imagesPrimaryHighRes: "images.primary.highRes"
        case .imagesVariantsSmall: "images.variants.small"
        case .imagesVariantsMedium: "images.variants.medium"
        case .imagesVariantsLarge: "images.variants.large"
        case .imagesVariantsHighRes: "images.variants.highRes"
        case .itemInfoByLineInfo: "itemInfo.byLineInfo"
        case .itemInfoContentInfo: "itemInfo.contentInfo"
        case .itemInfoContentRating: "itemInfo.contentRating"
        case .itemInfoClassifications: "itemInfo.classifications"
        case .itemInfoExternalIds: "itemInfo.externalIds"
        case .itemInfoFeatures: "itemInfo.features"
        case .itemInfoManufactureInfo: "itemInfo.manufactureInfo"
        case .itemInfoProductInfo: "itemInfo.productInfo"
        case .itemInfoTechnicalInfo: "itemInfo.technicalInfo"
        case .itemInfoTitle: "itemInfo.title"
        case .itemInfoTradeInInfo: "itemInfo.tradeInInfo"
        case .parentAsin: "parentASIN"
        case .offersV2ListingsAvailability: "offersV2.listings.availability"
        case .offersV2ListingsCondition: "offersV2.listings.condition"
        case .offersV2ListingsDealDetails: "offersV2.listings.dealDetails"
        case .offersV2ListingsIsBuyBoxWinner: "offersV2.listings.isBuyBoxWinner"
        case .offersV2ListingsLoyaltyPoints: "offersV2.listings.loyaltyPoints"
        case .offersV2ListingsMerchantInfo: "offersV2.listings.merchantInfo"
        case .offersV2ListingsPrice: "offersV2.listings.price"
        case .offersV2ListingsType: "offersV2.listings.type"
        case .variationSummaryPriceHighestPrice: "variationSummary.price.highestPrice"
        case .variationSummaryPriceLowestPrice: "variationSummary.price.lowestPrice"
        case .variationSummaryVariationDimension: "variationSummary.variationDimension"
        case .other(let value): value
        }
    }
}
