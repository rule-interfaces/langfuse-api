public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicAssignmentList: Hashable, Sendable, JSON.Coded {
        public var window: Langfuse.UnstableTopicWindow
        public var data: [Langfuse.UnstableTopicAssignment]
        public var meta: Langfuse.UnstableTopicResultListMeta

        public init(window: Langfuse.UnstableTopicWindow, data: [Langfuse.UnstableTopicAssignment], meta: Langfuse.UnstableTopicResultListMeta) {
            self.window = window
            self.data = data
            self.meta = meta
        }
    }
}
