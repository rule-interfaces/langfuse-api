import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupsListResponse: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        @Named("totalResults")
        public var totalResults: Int64
        @Named("startIndex")
        public var startIndex: Int64
        @Named("itemsPerPage")
        public var itemsPerPage: Int64
        @Named("Resources")
        public var resources: [Langfuse.ScimGroup]

        public init(schemas: [String], totalResults: Int64, startIndex: Int64, itemsPerPage: Int64, resources: [Langfuse.ScimGroup]) {
            self.schemas = schemas
            self.totalResults = totalResults
            self.startIndex = startIndex
            self.itemsPerPage = itemsPerPage
            self.resources = resources
        }
    }
}
