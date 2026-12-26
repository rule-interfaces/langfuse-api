public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScoresV3Response: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.ScoreV3]
        public var meta: Langfuse.GetScoresV3Meta

        public init(data: [Langfuse.ScoreV3], meta: Langfuse.GetScoresV3Meta) {
            self.data = data
            self.meta = meta
        }
    }
}
