import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceType: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var endpoint: String
        public var description: String
        public var schema: String
        @Named("schemaExtensions")
        public var schemaExtensions: [Langfuse.SchemaExtension]
        public var meta: Langfuse.ResourceMeta
        public var schemas: [String]?

        public init(
            id: String,
            name: String,
            endpoint: String,
            description: String,
            schema: String,
            schemaExtensions: [Langfuse.SchemaExtension],
            meta: Langfuse.ResourceMeta,
            schemas: [String]? = nil
        ) {
            self.id = id
            self.name = name
            self.endpoint = endpoint
            self.description = description
            self.schema = schema
            self.schemaExtensions = schemaExtensions
            self.meta = meta
            self.schemas = schemas
        }
    }
}
