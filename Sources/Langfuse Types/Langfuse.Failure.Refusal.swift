import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Langfuse.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Langfuse.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Langfuse.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Langfuse.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Langfuse.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Langfuse.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.kind, reason: explanation?.reason)
    }

    public func serialize(_ output: Langfuse.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Langfuse.Failure.Explanation.coder.serialize(Langfuse.Failure.Explanation(message: reason, code: code), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Langfuse.Failure.Refusal: Swift.Equatable {}
extension Langfuse.Failure.Refusal: Swift.Hashable {}
