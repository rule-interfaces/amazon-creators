import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRefinements: Hashable, Sendable, JSON.Coded {
        @Named("browseNode")
        public var browseNode: Amazon.Creators.Refinement?
        @Named("otherRefinements")
        public var otherRefinements: [Amazon.Creators.Refinement]?
        @Named("searchIndex")
        public var searchIndex: Amazon.Creators.Refinement?

        public init(browseNode: Amazon.Creators.Refinement? = nil, otherRefinements: [Amazon.Creators.Refinement]? = nil, searchIndex: Amazon.Creators.Refinement? = nil) {
            self.browseNode = browseNode
            self.otherRefinements = otherRefinements
            self.searchIndex = searchIndex
        }
    }
}
