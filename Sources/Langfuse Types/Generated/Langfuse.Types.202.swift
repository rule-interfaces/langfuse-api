public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelBooleanCriteria: Hashable, Sendable, JSON.Coded {
        public var `true`: Langfuse.DecisionModelBooleanCriterion?
        public var `false`: Langfuse.DecisionModelBooleanCriterion?

        public init(true: Langfuse.DecisionModelBooleanCriterion? = nil, false: Langfuse.DecisionModelBooleanCriterion? = nil) {
            self.`true` = `true`
            self.`false` = `false`
        }
    }
}
