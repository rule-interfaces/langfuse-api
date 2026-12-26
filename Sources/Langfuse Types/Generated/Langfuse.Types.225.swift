public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMultiQueryConfig: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var queries: [Langfuse.UnstableDashboardMultiQueryTabSource]
        public var display: Langfuse.UnstableDashboardMultiQueryDisplay
        public var formulas: [Langfuse.UnstableDashboardMultiQueryFormula]?

        public init(
            title: String,
            description: String,
            queries: [Langfuse.UnstableDashboardMultiQueryTabSource],
            display: Langfuse.UnstableDashboardMultiQueryDisplay,
            formulas: [Langfuse.UnstableDashboardMultiQueryFormula]? = nil
        ) {
            self.title = title
            self.description = description
            self.queries = queries
            self.display = display
            self.formulas = formulas
        }
    }
}
