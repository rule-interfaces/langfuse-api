public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptMetaListV3Meta: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var cursor: String?

        public init(limit: Int64, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}
