public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillFileContentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.SkillFileContent]

        public init(data: [Langfuse.SkillFileContent]) {
            self.data = data
        }
    }
}
