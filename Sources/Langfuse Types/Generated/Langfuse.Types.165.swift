import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillListPagination: Hashable, Sendable, JSON.Coded {
        @Named("hasNextPage")
        public var hasNextPage: Bool
        public var page: Int64
        public var limit: Int64
        @Named("totalItems")
        public var totalItems: Int64
        @Named("totalPages")
        public var totalPages: Int64

        public init(hasNextPage: Bool, page: Int64, limit: Int64, totalItems: Int64, totalPages: Int64) {
            self.hasNextPage = hasNextPage
            self.page = page
            self.limit = limit
            self.totalItems = totalItems
            self.totalPages = totalPages
        }
    }
}
