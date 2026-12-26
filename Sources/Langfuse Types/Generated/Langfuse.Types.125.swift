import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationRuleAssignment: Hashable, Sendable, JSON.Coded {
        @Named("evaluationRuleId")
        public var evaluationRuleId: String
        @Named("variableMappingOverride")
        public var variableMappingOverride: [Langfuse.PromptVariableMapping]?

        public init(evaluationRuleId: String, variableMappingOverride: [Langfuse.PromptVariableMapping]? = nil) {
            self.evaluationRuleId = evaluationRuleId
            self.variableMappingOverride = variableMappingOverride
        }
    }
}
