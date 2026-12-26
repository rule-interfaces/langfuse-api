public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDatasetItemResponse: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedDatasets: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.Dataset]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.Dataset], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
