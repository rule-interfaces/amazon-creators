import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refinement: Hashable, Sendable, JSON.Coded {
        public var bins: [Amazon.Creators.RefinementBin]?
        @Named("displayName")
        public var displayName: String?
        public var id: String?

        public init(bins: [Amazon.Creators.RefinementBin]? = nil, displayName: String? = nil, id: String? = nil) {
            self.bins = bins
            self.displayName = displayName
            self.id = id
        }
    }
}
