public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStorageIntegrationDeletionResponse: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedLlmConnections: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.LlmConnection]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.LlmConnection], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
