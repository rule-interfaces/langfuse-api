public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String
        public var type: String?

        public init(role: String, content: String, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}
