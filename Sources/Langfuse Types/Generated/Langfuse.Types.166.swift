import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillVersionFileReference: Hashable, Sendable, JSON.Coded {
        public var path: String
        @Named("sha256Hash")
        public var sha256Hash: String

        public init(path: String, sha256Hash: String) {
            self.path = path
            self.sha256Hash = sha256Hash
        }
    }
}
