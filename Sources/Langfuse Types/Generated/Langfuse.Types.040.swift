public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitFeedbackResponse: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthResponse: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var status: String

        public init(version: String, status: String) {
            self.version = version
            self.status = status
        }
    }
}
