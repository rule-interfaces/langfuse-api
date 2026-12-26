import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMeta: Hashable, Sendable, JSON.Coded {
        @Named("resourceType")
        public var resourceType: String
        public var created: String?
        @Named("lastModified")
        public var lastModified: String?

        public init(resourceType: String, created: String? = nil, lastModified: String? = nil) {
            self.resourceType = resourceType
            self.created = created
            self.lastModified = lastModified
        }
    }
}
