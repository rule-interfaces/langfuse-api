public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationRulesPage: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.EvaluationRule]
        public var meta: Langfuse.CursorMeta

        public init(data: [Langfuse.EvaluationRule], meta: Langfuse.CursorMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
