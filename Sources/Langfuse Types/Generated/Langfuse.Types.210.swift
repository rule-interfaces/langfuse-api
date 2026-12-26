public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaExtension: Hashable, Sendable, JSON.Coded {
        public var schema: String
        public var required: Bool

        public init(schema: String, required: Bool) {
            self.schema = schema
            self.required = required
        }
    }
}
