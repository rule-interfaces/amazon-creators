import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerReviews: Hashable, Sendable, JSON.Coded {
        public var count: Double?
        @Named("starRating")
        public var starRating: Amazon.Creators.Rating?

        public init(count: Double? = nil, starRating: Amazon.Creators.Rating? = nil) {
            self.count = count
            self.starRating = starRating
        }
    }
}
