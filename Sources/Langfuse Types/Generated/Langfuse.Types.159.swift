public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScoreBatchResults: Hashable, Sendable, JSON.Coded {
        public var accepted: Int64
        public var rejected: Int64
        public var errors: [Langfuse.CreateScoreBatchError]

        public init(accepted: Int64, rejected: Int64, errors: [Langfuse.CreateScoreBatchError]) {
            self.accepted = accepted
            self.rejected = rejected
            self.errors = errors
        }
    }
}
