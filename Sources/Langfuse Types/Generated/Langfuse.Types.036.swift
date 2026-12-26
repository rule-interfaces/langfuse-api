public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptMetaListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.PromptMeta]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.PromptMeta], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
