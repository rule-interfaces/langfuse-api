public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardDefinition: Hashable, Sendable, JSON.Coded {
        public var widgets: [Langfuse.UnstableDashboardPlacement]

        public init(widgets: [Langfuse.UnstableDashboardPlacement]) {
            self.widgets = widgets
        }
    }
}
