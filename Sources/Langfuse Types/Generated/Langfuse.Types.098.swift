import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstablePreviewTopicMapResponse: Hashable, Sendable, JSON.Coded {
        @Named("matchedTraceCount")
        public var matchedTraceCount: Int64
        @Named("sampledTraceCount")
        public var sampledTraceCount: Int64
        public var traces: [Langfuse.UnstableTopicMapPreviewTrace]
        public var coverage: [Langfuse.UnstableTopicMapPreviewCoverage]

        public init(matchedTraceCount: Int64, sampledTraceCount: Int64, traces: [Langfuse.UnstableTopicMapPreviewTrace], coverage: [Langfuse.UnstableTopicMapPreviewCoverage]) {
            self.matchedTraceCount = matchedTraceCount
            self.sampledTraceCount = sampledTraceCount
            self.traces = traces
            self.coverage = coverage
        }
    }
}
