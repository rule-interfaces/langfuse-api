import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceMeta: Hashable, Sendable, JSON.Coded {
        @Named("resourceType")
        public var resourceType: String
        public var location: String

        public init(resourceType: String, location: String) {
            self.resourceType = resourceType
            self.location = location
        }
    }
}
