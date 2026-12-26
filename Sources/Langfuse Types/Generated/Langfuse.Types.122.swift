public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorChatMessage: Hashable, Sendable, JSON.Coded {
        public var role: Langfuse.EvaluatorChatMessage.Role
        public var content: String

        public init(role: Langfuse.EvaluatorChatMessage.Role, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Langfuse.EvaluatorChatMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluatorChatMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case assistant
        case other(String)
    }
}
