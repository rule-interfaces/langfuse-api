public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedDatasetItems: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.DatasetItem]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.DatasetItem], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
