public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapList: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.UnstableTopicMap]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.UnstableTopicMap], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
