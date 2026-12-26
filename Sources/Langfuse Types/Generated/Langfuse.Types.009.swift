public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLlmConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedOrganizationModels: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.OrganizationModel]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.OrganizationModel], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
