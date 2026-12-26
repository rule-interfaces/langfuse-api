public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationRuleReadFilterBase: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var column: String
        public var `operator`: String
        public var value: JSON?

        public init(type: String, column: String, operator: String, value: JSON? = nil) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}
