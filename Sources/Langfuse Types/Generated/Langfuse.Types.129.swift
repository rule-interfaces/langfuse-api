import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDecisionModelEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UpdateDecisionModelEvaluatorRequest.TypeValue
        public var questions: [Langfuse.DecisionModelQuestion]
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingInput]
        public var name: String?
        public var description: String?

        public init(
            questions: [Langfuse.DecisionModelQuestion],
            modelConfig: Langfuse.EvaluatorModelConfig,
            variableMapping: [Langfuse.PromptVariableMappingInput],
            name: String? = nil,
            description: String? = nil
        ) {
            self.questions = questions
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
            self.name = name
            self.description = description
            self.type = .decisionModel
        }

        private init(
            type: Langfuse.UpdateDecisionModelEvaluatorRequest.TypeValue,
            questions: [Langfuse.DecisionModelQuestion],
            modelConfig: Langfuse.EvaluatorModelConfig,
            variableMapping: [Langfuse.PromptVariableMappingInput],
            name: String?,
            description: String?
        ) {
            self.type = type
            self.questions = questions
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
            self.name = name
            self.description = description
        }
    }
}

extension Langfuse.UpdateDecisionModelEvaluatorRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UpdateDecisionModelEvaluatorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisionModel = "decision_model"
    }
}
