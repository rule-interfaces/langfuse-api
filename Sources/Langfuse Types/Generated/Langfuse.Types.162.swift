import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillFileContent: Hashable, Sendable, JSON.Coded {
        @Named("sha256Hash")
        public var sha256Hash: String
        public var content: String

        public init(sha256Hash: String, content: String) {
            self.sha256Hash = sha256Hash
            self.content = content
        }
    }
}
