public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicWindow: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.from = from
            self.to = to
        }
    }
}
