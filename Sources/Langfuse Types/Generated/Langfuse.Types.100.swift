public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetOutputDefinitionInput: Hashable, Sendable, JSON.Coded {
        public var labels: Langfuse.UnstableTopicFacetLabelsInput?

        public init(labels: Langfuse.UnstableTopicFacetLabelsInput? = nil) {
            self.labels = labels
        }
    }
}
