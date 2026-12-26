public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorMeta: Hashable, Sendable, JSON.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}
