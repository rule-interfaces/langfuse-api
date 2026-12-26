public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetOutputDefinition: Hashable, Sendable, JSON.Coded {
        public var labels: Langfuse.UnstableTopicFacetLabels?

        public init(labels: Langfuse.UnstableTopicFacetLabels? = nil) {
            self.labels = labels
        }
    }
}
