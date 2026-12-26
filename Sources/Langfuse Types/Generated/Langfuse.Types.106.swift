import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageMeta: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        public var limit: Int64
        @Named("totalItems")
        public var totalItems: Int64
        @Named("totalPages")
        public var totalPages: Int64

        public init(page: Int64, limit: Int64, totalItems: Int64, totalPages: Int64) {
            self.page = page
            self.limit = limit
            self.totalItems = totalItems
            self.totalPages = totalPages
        }
    }
}
