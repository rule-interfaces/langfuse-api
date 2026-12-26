import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationRuleEvaluatorAssignmentInput: Hashable, Sendable, JSON.Coded {
        @Named("evaluatorId")
        public var evaluatorId: String
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingInput]?

        public init(evaluatorId: String, variableMapping: [Langfuse.PromptVariableMappingInput]? = nil) {
            self.evaluatorId = evaluatorId
            self.variableMapping = variableMapping
        }
    }
}
