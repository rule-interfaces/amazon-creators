public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var primary: Amazon.Creators.ImageType?
        public var variants: [Amazon.Creators.ImageType]?

        public init(primary: Amazon.Creators.ImageType? = nil, variants: [Amazon.Creators.ImageType]? = nil) {
            self.primary = primary
            self.variants = variants
        }
    }
}
