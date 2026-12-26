import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTextPromptRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prompt: String
        public var config: JSON?
        public var type: String?
        public var labels: [String]?
        public var tags: [String]?
        @Named("commitMessage")
        public var commitMessage: String?

        public init(name: String, prompt: String, config: JSON? = nil, type: String? = nil, labels: [String]? = nil, tags: [String]? = nil, commitMessage: String? = nil) {
            self.name = name
            self.prompt = prompt
            self.config = config
            self.type = type
            self.labels = labels
            self.tags = tags
            self.commitMessage = commitMessage
        }
    }
}
