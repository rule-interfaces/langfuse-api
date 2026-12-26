import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum Prompt: Hashable, Sendable, JSON.Coded {
        indirect case chatPrompt(Langfuse.Prompt.ChatPrompt)
        indirect case textPrompt(Langfuse.Prompt.TextPrompt)
        case other(JSON)
    }
}

extension Langfuse.Prompt.ChatPrompt.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.Prompt.ChatPrompt {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chat
    }
}

extension Langfuse.Prompt.TextPrompt.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.Prompt.TextPrompt {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Langfuse.Prompt {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("chat") { return .chatPrompt(try Langfuse.Prompt.ChatPrompt.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textPrompt(try Langfuse.Prompt.TextPrompt.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatPrompt(let value): try Langfuse.Prompt.ChatPrompt.coder.json(value)
                case .textPrompt(let value): try Langfuse.Prompt.TextPrompt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.Prompt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatPrompt: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.Prompt.ChatPrompt.TypeValue
        public var prompt: [Langfuse.ChatMessageWithPlaceholders]
        public var name: String
        public var version: Int64
        public var config: JSON
        public var labels: [String]
        public var tags: [String]
        @Named("commitMessage")
        public var commitMessage: String?
        @Named("resolutionGraph")
        public var resolutionGraph: JSON?

        public init(
            prompt: [Langfuse.ChatMessageWithPlaceholders],
            name: String,
            version: Int64,
            config: JSON,
            labels: [String],
            tags: [String],
            commitMessage: String? = nil,
            resolutionGraph: JSON? = nil
        ) {
            self.prompt = prompt
            self.name = name
            self.version = version
            self.config = config
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
            self.resolutionGraph = resolutionGraph
            self.type = .chat
        }

        private init(
            type: Langfuse.Prompt.ChatPrompt.TypeValue,
            prompt: [Langfuse.ChatMessageWithPlaceholders],
            name: String,
            version: Int64,
            config: JSON,
            labels: [String],
            tags: [String],
            commitMessage: String?,
            resolutionGraph: JSON?
        ) {
            self.type = type
            self.prompt = prompt
            self.name = name
            self.version = version
            self.config = config
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
            self.resolutionGraph = resolutionGraph
        }
    }
}

extension Langfuse.Prompt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextPrompt: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.Prompt.TextPrompt.TypeValue
        public var prompt: String
        public var name: String
        public var version: Int64
        public var config: JSON
        public var labels: [String]
        public var tags: [String]
        @Named("commitMessage")
        public var commitMessage: String?
        @Named("resolutionGraph")
        public var resolutionGraph: JSON?

        public init(prompt: String, name: String, version: Int64, config: JSON, labels: [String], tags: [String], commitMessage: String? = nil, resolutionGraph: JSON? = nil) {
            self.prompt = prompt
            self.name = name
            self.version = version
            self.config = config
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
            self.resolutionGraph = resolutionGraph
            self.type = .text
        }

        private init(
            type: Langfuse.Prompt.TextPrompt.TypeValue,
            prompt: String,
            name: String,
            version: Int64,
            config: JSON,
            labels: [String],
            tags: [String],
            commitMessage: String?,
            resolutionGraph: JSON?
        ) {
            self.type = type
            self.prompt = prompt
            self.name = name
            self.version = version
            self.config = config
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
            self.resolutionGraph = resolutionGraph
        }
    }
}
