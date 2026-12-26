public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicSummaryList: Hashable, Sendable, JSON.Coded {
        public var window: Langfuse.UnstableTopicWindow
        public var data: [Langfuse.UnstableTopicSummary]
        public var meta: Langfuse.UnstableTopicResultListMeta

        public init(window: Langfuse.UnstableTopicWindow, data: [Langfuse.UnstableTopicSummary], meta: Langfuse.UnstableTopicResultListMeta) {
            self.window = window
            self.data = data
            self.meta = meta
        }
    }
}
