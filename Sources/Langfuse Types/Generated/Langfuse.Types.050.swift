public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDeletionResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var message: String

        public init(success: Bool, message: String) {
            self.success = success
            self.message = message
        }
    }
}
