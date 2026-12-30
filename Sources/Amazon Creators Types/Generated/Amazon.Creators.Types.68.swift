import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DealDetails: Hashable, Sendable, JSON.Coded {
        @Named("accessType")
        public var accessType: String?
        public var badge: String?
        @Named("earlyAccessDurationInMilliseconds")
        public var earlyAccessDurationInMilliseconds: Double?
        @Named("endTime")
        public var endTime: String?
        @Named("percentClaimed")
        public var percentClaimed: Double?
        @Named("startTime")
        public var startTime: String?

        public init(
            accessType: String? = nil,
            badge: String? = nil,
            earlyAccessDurationInMilliseconds: Double? = nil,
            endTime: String? = nil,
            percentClaimed: Double? = nil,
            startTime: String? = nil
        ) {
            self.accessType = accessType
            self.badge = badge
            self.earlyAccessDurationInMilliseconds = earlyAccessDurationInMilliseconds
            self.endTime = endTime
            self.percentClaimed = percentClaimed
            self.startTime = startTime
        }
    }
}
