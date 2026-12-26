public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.Comment]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.Comment], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCommentResponse: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
