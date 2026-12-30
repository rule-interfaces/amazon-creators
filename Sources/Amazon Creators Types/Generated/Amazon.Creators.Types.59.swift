import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contributor: Hashable, Sendable, JSON.Coded {
        public var locale: String?
        public var name: String?
        public var role: String?
        @Named("roleType")
        public var roleType: String?

        public init(locale: String? = nil, name: String? = nil, role: String? = nil, roleType: String? = nil) {
            self.locale = locale
            self.name = name
            self.role = role
            self.roleType = roleType
        }
    }
}
