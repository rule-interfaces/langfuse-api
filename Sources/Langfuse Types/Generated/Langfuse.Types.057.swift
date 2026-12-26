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

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimEmail: Hashable, Sendable, JSON.Coded {
        public var primary: Bool
        public var value: String
        public var type: String

        public init(primary: Bool, value: String, type: String) {
            self.primary = primary
            self.value = value
            self.type = type
        }
    }
}
