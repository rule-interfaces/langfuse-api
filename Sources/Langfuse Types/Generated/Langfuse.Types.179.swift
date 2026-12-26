public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapPreviewTrace: Hashable, Sendable, JSON.Coded {
        @Named("traceId")
        public var traceId: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(traceId: String, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.traceId = traceId
            self.startTime = startTime
        }
    }
}
