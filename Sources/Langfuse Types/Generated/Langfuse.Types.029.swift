public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsPage: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.Evaluator]
        public var meta: Langfuse.CursorMeta

        public init(data: [Langfuse.Evaluator], meta: Langfuse.CursorMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
