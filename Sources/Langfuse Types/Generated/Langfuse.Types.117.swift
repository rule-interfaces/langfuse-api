import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorAssignment: Hashable, Sendable, JSON.Coded {
        @Named("evaluatorId")
        public var evaluatorId: String
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMapping]?

        public init(evaluatorId: String, variableMapping: [Langfuse.PromptVariableMapping]? = nil) {
            self.evaluatorId = evaluatorId
            self.variableMapping = variableMapping
        }
    }
}
