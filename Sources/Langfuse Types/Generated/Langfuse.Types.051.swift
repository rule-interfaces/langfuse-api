public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptMetaListV3Response: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.PromptMetaV3]
        public var meta: Langfuse.PromptMetaListV3Meta

        public init(data: [Langfuse.PromptMetaV3], meta: Langfuse.PromptMetaListV3Meta) {
            self.data = data
            self.meta = meta
        }
    }
}
