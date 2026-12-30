import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferSavingBasis: Hashable, Sendable, JSON.Coded {
        public var money: Amazon.Creators.Money?
        @Named("savingBasisType")
        public var savingBasisType: Amazon.Creators.SavingBasisType?
        @Named("savingBasisTypeLabel")
        public var savingBasisTypeLabel: String?

        public init(money: Amazon.Creators.Money? = nil, savingBasisType: Amazon.Creators.SavingBasisType? = nil, savingBasisTypeLabel: String? = nil) {
            self.money = money
            self.savingBasisType = savingBasisType
            self.savingBasisTypeLabel = savingBasisTypeLabel
        }
    }
}
