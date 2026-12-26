public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillMetaListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.SkillMeta]
        public var meta: Langfuse.SkillListPagination

        public init(data: [Langfuse.SkillMeta], meta: Langfuse.SkillListPagination) {
            self.data = data
            self.meta = meta
        }
    }
}
