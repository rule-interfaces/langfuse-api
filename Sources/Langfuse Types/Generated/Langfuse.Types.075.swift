public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableBillableUnitsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.UnstableBillableUnitsRow]
        @Named("usageRecordedFrom")
        public var usageRecordedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: [Langfuse.UnstableBillableUnitsRow], usageRecordedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.usageRecordedFrom = usageRecordedFrom
        }
    }
}
