public import Amazon
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var type: String?
        public var message: String?
        public var reason: String?
        public var fieldList: [Amazon.Creators.Failure.Fault]?
        @Named("resourceId")
        public var resource: String?
        @Named("resourceType")
        public var kind: String?
        @Named("serviceCode")
        public var service: String?
        @Named("quotaCode")
        public var quota: String?

        public init(
            type: String? = nil,
            message: String? = nil,
            reason: String? = nil,
            fieldList: [Amazon.Creators.Failure.Fault]? = nil,
            resource: String? = nil,
            kind: String? = nil,
            service: String? = nil,
            quota: String? = nil
        ) {
            self.type = type
            self.message = message
            self.reason = reason
            self.fieldList = fieldList
            self.resource = resource
            self.kind = kind
            self.service = service
            self.quota = quota
        }
    }
}
