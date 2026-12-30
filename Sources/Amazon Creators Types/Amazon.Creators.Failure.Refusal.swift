public import Amazon
import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Amazon.Creators.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Amazon.Creators.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Amazon.Creators.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.Creators.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let failure = Amazon.Creators.Failure.refused(input.status, Self.explanation(input.content ?? []))
        input.content = nil
        return failure
    }

    public func serialize(_ output: Amazon.Creators.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let explanation) = output else { throw .unprintable }
        var written: [UInt8] = []
        do throws(JSON.Error) {
            try Amazon.Creators.Failure.Explanation.coder.serialize(explanation, into: &written)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.content = written.map(Byte.init(bitPattern:))
    }

    private static func explanation(_ content: [Byte]) -> Amazon.Creators.Failure.Explanation {
        do throws(JSON.Error) {
            return try Amazon.Creators.Failure.Explanation.coder.parse(content.span)
        } catch {
            return Amazon.Creators.Failure.Explanation()
        }
    }
}

extension Amazon.Creators.Failure.Refusal: Swift.Equatable {}
extension Amazon.Creators.Failure.Refusal: Swift.Hashable {}
