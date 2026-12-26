public import Langfuse_Types

extension Langfuse.Path {
    public struct AnnotationQueues: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var annotationQueues: Langfuse.Path.AnnotationQueues { .init(contract: contract) }
}

extension Langfuse.Path.AnnotationQueues {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.PaginatedAnnotationQueues {
        try await self.contract.annotationQueues.list(LangfuseContracts.API.AnnotationQueues.Request.ListQuery(page: page, limit: limit))
    }

    public func create(name: String, scoreConfigIds: [String], description: String? = nil) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueue {
        try await self.contract.annotationQueues.create(LangfuseContracts.API.AnnotationQueues.Request.Create(name: name, scoreConfigIds: scoreConfigIds, description: description))
    }
}
