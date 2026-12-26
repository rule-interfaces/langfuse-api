public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreConfigs: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.ScoreConfig]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.ScoreConfig], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
