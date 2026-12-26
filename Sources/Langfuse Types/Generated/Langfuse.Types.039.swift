public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentItemsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.ExperimentItem]
        public var meta: Langfuse.ExperimentsResponseMeta

        public init(data: [Langfuse.ExperimentItem], meta: Langfuse.ExperimentsResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
