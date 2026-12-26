public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelAttribute: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: Langfuse.OtelAttributeValue?

        public init(key: String? = nil, value: Langfuse.OtelAttributeValue? = nil) {
            self.key = key
            self.value = value
        }
    }
}
