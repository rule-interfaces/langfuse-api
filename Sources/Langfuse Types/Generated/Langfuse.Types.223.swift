public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelBooleanCriterion: Hashable, Sendable, JSON.Coded {
        public var description: Langfuse.DecisionModelEntry

        public init(description: Langfuse.DecisionModelEntry) {
            self.description = description
        }
    }
}
