import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetVersion: Hashable, Sendable, JSON.Coded {
        @Named("facetId")
        public var facetId: String
        public var version: Int64

        public init(facetId: String, version: Int64) {
            self.facetId = facetId
            self.version = version
        }
    }
}
