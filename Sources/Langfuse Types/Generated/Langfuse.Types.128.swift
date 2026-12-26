import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLlmAsJudgeEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UpdateLlmAsJudgeEvaluatorRequest.TypeValue
        public var prompt: Langfuse.EvaluatorChatPromptInput
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.EvaluatorOutputDefinition
        public var name: String?
        public var description: String?
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig?
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingInput]?

        public init(
            prompt: Langfuse.EvaluatorChatPromptInput,
            outputDefinition: Langfuse.EvaluatorOutputDefinition,
            name: String? = nil,
            description: String? = nil,
            modelConfig: Langfuse.EvaluatorModelConfig? = nil,
            variableMapping: [Langfuse.PromptVariableMappingInput]? = nil
        ) {
            self.prompt = prompt
            self.outputDefinition = outputDefinition
            self.name = name
            self.description = description
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
            self.type = .llmAsJudge
        }

        private init(
            type: Langfuse.UpdateLlmAsJudgeEvaluatorRequest.TypeValue,
            prompt: Langfuse.EvaluatorChatPromptInput,
            outputDefinition: Langfuse.EvaluatorOutputDefinition,
            name: String?,
            description: String?,
            modelConfig: Langfuse.EvaluatorModelConfig?,
            variableMapping: [Langfuse.PromptVariableMappingInput]?
        ) {
            self.type = type
            self.prompt = prompt
            self.outputDefinition = outputDefinition
            self.name = name
            self.description = description
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
        }
    }
}

extension Langfuse.UpdateLlmAsJudgeEvaluatorRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UpdateLlmAsJudgeEvaluatorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llmAsJudge = "llm_as_judge"
    }
}
