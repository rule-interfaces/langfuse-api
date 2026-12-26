public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicList: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.UnstableTopic]
        public var facets: [Langfuse.UnstableTopicFacetCounts]
        public var meta: Langfuse.PageMeta
        public var window: Langfuse.UnstableTopicWindow?

        public init(data: [Langfuse.UnstableTopic], facets: [Langfuse.UnstableTopicFacetCounts], meta: Langfuse.PageMeta, window: Langfuse.UnstableTopicWindow? = nil) {
            self.data = data
            self.facets = facets
            self.meta = meta
            self.window = window
        }
    }
}
