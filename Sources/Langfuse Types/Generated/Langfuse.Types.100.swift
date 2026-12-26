public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetOutputConfigInput: Hashable, Sendable, JSON.Coded {
        public var clustering: Langfuse.UnstableTopicFacetClusteringInput?
        public var display: Langfuse.UnstableTopicFacetDisplayInput?

        public init(clustering: Langfuse.UnstableTopicFacetClusteringInput? = nil, display: Langfuse.UnstableTopicFacetDisplayInput? = nil) {
            self.clustering = clustering
            self.display = display
        }
    }
}
