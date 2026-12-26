public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableBillableUnitsRow: Hashable, Sendable, JSON.Coded {
        public var bucket: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("projectId")
        public var projectId: String
        public var count: Int64
        public var traces: Int64
        public var observations: Int64
        public var scores: Int64
        @Named("topicFacetSummaries")
        public var topicFacetSummaries: Int64

        public init(bucket: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, projectId: String, count: Int64, traces: Int64, observations: Int64, scores: Int64, topicFacetSummaries: Int64) {
            self.bucket = bucket
            self.projectId = projectId
            self.count = count
            self.traces = traces
            self.observations = observations
            self.scores = scores
            self.topicFacetSummaries = topicFacetSummaries
        }
    }
}
