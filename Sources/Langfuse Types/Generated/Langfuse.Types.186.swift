public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetOutputConfig: Hashable, Sendable, JSON.Coded {
        public var clustering: Langfuse.UnstableTopicFacetClustering
        public var display: Langfuse.UnstableTopicFacetDisplay

        public init(clustering: Langfuse.UnstableTopicFacetClustering, display: Langfuse.UnstableTopicFacetDisplay) {
            self.clustering = clustering
            self.display = display
        }
    }
}
