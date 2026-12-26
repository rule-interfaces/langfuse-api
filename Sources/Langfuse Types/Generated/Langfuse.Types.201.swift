public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelChoiceCriterion: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: Langfuse.DecisionModelEntry?

        public init(value: String, description: Langfuse.DecisionModelEntry? = nil) {
            self.value = value
            self.description = description
        }
    }
}
