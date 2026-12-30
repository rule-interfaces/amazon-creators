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
        public var resourceId: String?
        public var resourceType: String?
        public var serviceCode: String?
        public var quotaCode: String?

        public init(
            type: String? = nil,
            message: String? = nil,
            reason: String? = nil,
            fieldList: [Amazon.Creators.Failure.Fault]? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            serviceCode: String? = nil,
            quotaCode: String? = nil
        ) {
            self.type = type
            self.message = message
            self.reason = reason
            self.fieldList = fieldList
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.serviceCode = serviceCode
            self.quotaCode = quotaCode
        }
    }
}
