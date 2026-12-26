public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetList: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.UnstableTopicFacet]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.UnstableTopicFacet], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
