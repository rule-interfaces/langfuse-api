public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableRefreshTopicMapResponse: Hashable, Sendable, JSON.Coded {
        @Named("mapId")
        public var mapId: String
        public var runs: [Langfuse.UnstableTopicMapRefreshRun]
        @Named("availableAt")
        public var availableAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(mapId: String, runs: [Langfuse.UnstableTopicMapRefreshRun], availableAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.mapId = mapId
            self.runs = runs
            self.availableAt = availableAt
        }
    }
}
