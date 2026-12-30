import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageType: Hashable, Sendable, JSON.Coded {
        public var small: Amazon.Creators.ImageSize?
        public var medium: Amazon.Creators.ImageSize?
        public var large: Amazon.Creators.ImageSize?
        @Named("hiRes")
        public var hiRes: Amazon.Creators.ImageSize?

        public init(small: Amazon.Creators.ImageSize? = nil, medium: Amazon.Creators.ImageSize? = nil, large: Amazon.Creators.ImageSize? = nil, hiRes: Amazon.Creators.ImageSize? = nil) {
            self.small = small
            self.medium = medium
            self.large = large
            self.hiRes = hiRes
        }
    }
}
