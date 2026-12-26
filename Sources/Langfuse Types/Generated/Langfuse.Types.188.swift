public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetRef: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var version: Int64

        public init(id: String, name: String, version: Int64) {
            self.id = id
            self.name = name
            self.version = version
        }
    }
}
