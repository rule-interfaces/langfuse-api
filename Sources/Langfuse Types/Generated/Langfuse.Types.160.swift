public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScoreBatchResponse: Hashable, Sendable, JSON.Coded {
        public let message: Langfuse.CreateScoreBatchResponse.Message

        public init() {
            self.message = .accepted
        }

        private init(message: Langfuse.CreateScoreBatchResponse.Message) {
            self.message = message
        }
    }
}

extension Langfuse.CreateScoreBatchResponse.Message {
    public var description: String { rawValue }
}

extension Langfuse.CreateScoreBatchResponse {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accepted = "Accepted"
    }
}
