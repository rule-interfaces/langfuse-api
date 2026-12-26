import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapRefreshAttempt: Hashable, Sendable, JSON.Coded {
        @Named("facetVersion")
        public var facetVersion: Int64
        public var status: String
        @Named("facetId")
        public var facetId: String
        @Named("runId")
        public var runId: String
        public var reason: String?

        public init(facetVersion: Int64, status: String, facetId: String, runId: String, reason: String? = nil) {
            self.facetVersion = facetVersion
            self.status = status
            self.facetId = facetId
            self.runId = runId
            self.reason = reason
        }
    }
}
