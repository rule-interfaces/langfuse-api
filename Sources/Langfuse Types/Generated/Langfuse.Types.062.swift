import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroup: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var meta: Langfuse.GroupMeta
        @Named("externalId")
        public var externalId: String?
        public var members: [Langfuse.ScimGroupMember]?

        public init(schemas: [String], id: String, displayName: String, meta: Langfuse.GroupMeta, externalId: String? = nil, members: [Langfuse.ScimGroupMember]? = nil) {
            self.schemas = schemas
            self.id = id
            self.displayName = displayName
            self.meta = meta
            self.externalId = externalId
            self.members = members
        }
    }
}
