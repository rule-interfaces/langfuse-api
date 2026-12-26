public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedEvaluationRule: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorVersionsPage: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.EvaluatorVersion]
        public var meta: Langfuse.CursorMeta

        public init(data: [Langfuse.EvaluatorVersion], meta: Langfuse.CursorMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
