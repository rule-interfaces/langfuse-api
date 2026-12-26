public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardList: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.UnstableDashboard]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.UnstableDashboard], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
