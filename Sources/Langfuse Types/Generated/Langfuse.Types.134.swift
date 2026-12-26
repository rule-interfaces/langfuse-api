import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatPromptRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prompt: [Langfuse.ChatMessageWithPlaceholders]
        public let type: Langfuse.CreateChatPromptRequest.TypeValue
        public var config: JSON?
        public var labels: [String]?
        public var tags: [String]?
        @Named("commitMessage")
        public var commitMessage: String?

        public init(name: String, prompt: [Langfuse.ChatMessageWithPlaceholders], config: JSON? = nil, labels: [String]? = nil, tags: [String]? = nil, commitMessage: String? = nil) {
            self.name = name
            self.prompt = prompt
            self.config = config
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
            self.type = .chat
        }

        private init(
            name: String,
            prompt: [Langfuse.ChatMessageWithPlaceholders],
            type: Langfuse.CreateChatPromptRequest.TypeValue,
            config: JSON?,
            labels: [String]?,
            tags: [String]?,
            commitMessage: String?
        ) {
            self.name = name
            self.prompt = prompt
            self.type = type
            self.config = config
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
        }
    }
}

extension Langfuse.CreateChatPromptRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.CreateChatPromptRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chat
    }
}
