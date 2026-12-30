public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferLoyaltyPointsV2: Hashable, Sendable, JSON.Coded {
        public var points: Double?

        public init(points: Double? = nil) {
            self.points = points
        }
    }
}
