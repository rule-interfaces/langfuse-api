public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicResultListMeta: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var comment: String?

        public init(cursor: String? = nil, comment: String? = nil) {
            self.cursor = cursor
            self.comment = comment
        }
    }
}
