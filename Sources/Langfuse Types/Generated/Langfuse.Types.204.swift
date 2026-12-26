public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaceholderMessage: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String?

        public init(name: String, type: String? = nil) {
            self.name = name
            self.type = type
        }
    }
}
