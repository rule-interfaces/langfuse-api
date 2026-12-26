public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservationsV2Meta: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var cursor: String?

        public init(comment: String? = nil, cursor: String? = nil) {
            self.comment = comment
            self.cursor = cursor
        }
    }
}
