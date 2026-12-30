import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentInfo: Hashable, Sendable, JSON.Coded {
        public var edition: Amazon.Creators.SingleStringValuedAttribute?
        public var languages: Amazon.Creators.Languages?
        @Named("pagesCount")
        public var pagesCount: Amazon.Creators.SingleIntegerValuedAttribute?
        @Named("publicationDate")
        public var publicationDate: Amazon.Creators.SingleStringValuedAttribute?

        public init(
            edition: Amazon.Creators.SingleStringValuedAttribute? = nil,
            languages: Amazon.Creators.Languages? = nil,
            pagesCount: Amazon.Creators.SingleIntegerValuedAttribute? = nil,
            publicationDate: Amazon.Creators.SingleStringValuedAttribute? = nil
        ) {
            self.edition = edition
            self.languages = languages
            self.pagesCount = pagesCount
            self.publicationDate = publicationDate
        }
    }
}
