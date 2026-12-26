import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var message: String?
        public var code: String?
        public var error: JSON?
        public var detail: String?

        public init(message: String? = nil, code: String? = nil, error: JSON? = nil, detail: String? = nil) {
            self.message = message
            self.code = code
            self.error = error
            self.detail = detail
        }
    }
}

extension Langfuse.Failure.Explanation {
    public var kind: String? {
        if let code { return code }
        return message == nil ? nil : text
    }

    public var reason: String? { message ?? detail ?? text }

    private var text: String? {
        guard let error else { return nil }
        do throws(JSON.Error) {
            return try String.coder.parse(json: error)
        } catch {
            return nil
        }
    }
}
