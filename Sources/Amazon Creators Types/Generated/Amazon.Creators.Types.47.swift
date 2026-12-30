import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRating: Hashable, Sendable, JSON.Coded {
        @Named("audienceRating")
        public var audienceRating: Amazon.Creators.SingleStringValuedAttribute?

        public init(audienceRating: Amazon.Creators.SingleStringValuedAttribute? = nil) {
            self.audienceRating = audienceRating
        }
    }
}
