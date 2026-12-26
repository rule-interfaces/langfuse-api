public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapRefresh: Hashable, Sendable, JSON.Coded {
        public var running: Bool
        public var runs: [Langfuse.UnstableTopicMapRefreshAttempt]?
        @Named("availableAt")
        public var availableAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(running: Bool, runs: [Langfuse.UnstableTopicMapRefreshAttempt]? = nil, availableAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.running = running
            self.runs = runs
            self.availableAt = availableAt
        }
    }
}
