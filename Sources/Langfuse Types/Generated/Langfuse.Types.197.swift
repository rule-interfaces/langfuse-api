public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationRuleReadFilterWithKey: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String
        public var column: String
        public var `operator`: String
        public var value: JSON?

        public init(key: String, type: String, column: String, operator: String, value: JSON? = nil) {
            self.key = key
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}
