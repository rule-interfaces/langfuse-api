public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetList: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.UnstableDashboardWidgetRead]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.UnstableDashboardWidgetRead], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
