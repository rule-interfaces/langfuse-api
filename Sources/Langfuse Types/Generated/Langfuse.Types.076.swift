public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetDimension: Hashable, Sendable, JSON.Coded {
        public var field: String

        public init(field: String) {
            self.field = field
        }
    }
}
