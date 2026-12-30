import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferPriceV2: Hashable, Sendable, JSON.Coded {
        public var money: Amazon.Creators.Money?
        @Named("pricePerUnit")
        public var pricePerUnit: Amazon.Creators.Money?
        public var savings: Amazon.Creators.OfferSavings?
        @Named("savingBasis")
        public var savingBasis: Amazon.Creators.OfferSavingBasis?

        public init(
            money: Amazon.Creators.Money? = nil,
            pricePerUnit: Amazon.Creators.Money? = nil,
            savings: Amazon.Creators.OfferSavings? = nil,
            savingBasis: Amazon.Creators.OfferSavingBasis? = nil
        ) {
            self.money = money
            self.pricePerUnit = pricePerUnit
            self.savings = savings
            self.savingBasis = savingBasis
        }
    }
}
