public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedModels: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.Model]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.Model], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
