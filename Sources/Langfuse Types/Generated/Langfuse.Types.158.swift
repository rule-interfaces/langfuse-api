import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMeta: Hashable, Sendable, JSON.Coded {
        @Named("resourceType")
        public var resourceType: String
        public var created: String
        @Named("lastModified")
        public var lastModified: String
        public var location: String

        public init(resourceType: String, created: String, lastModified: String, location: String) {
            self.resourceType = resourceType
            self.created = created
            self.lastModified = lastModified
            self.location = location
        }
    }
}
