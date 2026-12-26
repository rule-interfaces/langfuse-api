public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimName: Hashable, Sendable, JSON.Coded {
        public var formatted: String?

        public init(formatted: String? = nil) {
            self.formatted = formatted
        }
    }
}
