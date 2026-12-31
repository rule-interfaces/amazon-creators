public import Amazon
import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Amazon.Creators.Failure {
    @Memberwise
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var type: String?
        public var message: String?
        public var reason: String?
        public var fieldList: [Amazon.Creators.Failure.Fault]?
        @Named("resourceId")
        public var resource: String? = nil
        @Named("resourceType")
        public var kind: String? = nil
        @Named("serviceCode")
        public var service: String? = nil
        @Named("quotaCode")
        public var quota: String? = nil
    }
}
