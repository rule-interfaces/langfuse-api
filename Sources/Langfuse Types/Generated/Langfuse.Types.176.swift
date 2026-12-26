public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapFacet: Hashable, Sendable, JSON.Coded {
        @Named("facetId")
        public var facetId: String
        @Named("facetName")
        public var facetName: String
        @Named("facetVersion")
        public var facetVersion: Int64
        @Named("topicCount")
        public var topicCount: Int64
        @Named("clusteringRunId")
        public var clusteringRunId: String?
        public var outcome: String?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            facetId: String,
            facetName: String,
            facetVersion: Int64,
            topicCount: Int64,
            clusteringRunId: String? = nil,
            outcome: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.facetId = facetId
            self.facetName = facetName
            self.facetVersion = facetVersion
            self.topicCount = topicCount
            self.clusteringRunId = clusteringRunId
            self.outcome = outcome
            self.completedAt = completedAt
        }
    }
}
