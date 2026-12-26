public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetFilter: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var `operator`: String
        public var type: String
        public var value: JSON?
        public var key: String?

        public init(column: String, operator: String, type: String, value: JSON? = nil, key: String? = nil) {
            self.column = column
            self.`operator` = `operator`
            self.type = type
            self.value = value
            self.key = key
        }
    }
}
