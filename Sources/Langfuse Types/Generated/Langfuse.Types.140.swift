public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelResource: Hashable, Sendable, JSON.Coded {
        public var attributes: [Langfuse.OtelAttribute]?

        public init(attributes: [Langfuse.OtelAttribute]? = nil) {
            self.attributes = attributes
        }
    }
}
