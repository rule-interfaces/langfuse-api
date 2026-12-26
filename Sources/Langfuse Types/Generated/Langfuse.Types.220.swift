import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicAssignmentTopic: Hashable, Sendable, JSON.Coded {
        @Named("stableId")
        public var stableId: String
        @Named("versionId")
        public var versionId: String
        public var name: String

        public init(stableId: String, versionId: String, name: String) {
            self.stableId = stableId
            self.versionId = versionId
            self.name = name
        }
    }
}
