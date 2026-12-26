public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var description: String
        public var attributes: [JSON]
        public var meta: Langfuse.ResourceMeta

        public init(id: String, name: String, description: String, attributes: [JSON], meta: Langfuse.ResourceMeta) {
            self.id = id
            self.name = name
            self.description = description
            self.attributes = attributes
            self.meta = meta
        }
    }
}
