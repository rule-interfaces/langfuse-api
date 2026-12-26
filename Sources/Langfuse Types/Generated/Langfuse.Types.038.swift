public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.Experiment]
        public var meta: Langfuse.ExperimentsResponseMeta

        public init(data: [Langfuse.Experiment], meta: Langfuse.ExperimentsResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
