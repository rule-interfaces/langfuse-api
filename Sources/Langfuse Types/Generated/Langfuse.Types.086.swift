public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDeleteDashboardPlacementResponse: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
