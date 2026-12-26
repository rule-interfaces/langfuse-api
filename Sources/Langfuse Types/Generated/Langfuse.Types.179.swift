import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapPreviewCoverage: Hashable, Sendable, JSON.Coded {
        @Named("summarizedCount")
        public var summarizedCount: Int64
        @Named("facetId")
        public var facetId: String
        public var version: Int64

        public init(summarizedCount: Int64, facetId: String, version: Int64) {
            self.summarizedCount = summarizedCount
            self.facetId = facetId
            self.version = version
        }
    }
}
