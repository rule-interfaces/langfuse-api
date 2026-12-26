import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTypesResponse: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        @Named("totalResults")
        public var totalResults: Int64
        @Named("Resources")
        public var resources: [Langfuse.ResourceType]

        public init(schemas: [String], totalResults: Int64, resources: [Langfuse.ResourceType]) {
            self.schemas = schemas
            self.totalResults = totalResults
            self.resources = resources
        }
    }
}
