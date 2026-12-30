public import Amazon
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Creators.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Fault: JSON.Coded, Hashable, Sendable {
        public var name: String?
        public var message: String?

        public init(name: String? = nil, message: String? = nil) {
            self.name = name
            self.message = message
        }
    }
}
