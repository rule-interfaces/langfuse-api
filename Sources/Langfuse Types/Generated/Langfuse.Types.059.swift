import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimUser: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        public var id: String
        @Named("userName")
        public var userName: String
        public var active: Bool
        public var name: Langfuse.ScimName
        public var emails: [Langfuse.ScimEmail]
        public var meta: Langfuse.UserMeta
        @Named("displayName")
        public var displayName: String?

        public init(schemas: [String], id: String, userName: String, active: Bool, name: Langfuse.ScimName, emails: [Langfuse.ScimEmail], meta: Langfuse.UserMeta, displayName: String? = nil) {
            self.schemas = schemas
            self.id = id
            self.userName = userName
            self.active = active
            self.name = name
            self.emails = emails
            self.meta = meta
            self.displayName = displayName
        }
    }
}
