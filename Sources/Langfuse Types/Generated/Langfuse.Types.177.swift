import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapRefreshRun: Hashable, Sendable, JSON.Coded {
        @Named("facetId")
        public var facetId: String
        @Named("runId")
        public var runId: String

        public init(facetId: String, runId: String) {
            self.facetId = facetId
            self.runId = runId
        }
    }
}
