public import Langfuse_Types

extension Langfuse.Path.AnnotationQueue {
    public struct Items: Sendable {
        package let contract: LangfuseContracts.API
        package let queueId: String
    }
}

extension Langfuse.Path.AnnotationQueue {
    public var items: Langfuse.Path.AnnotationQueue.Items { .init(contract: contract, queueId: queueId) }
}

extension Langfuse.Path.AnnotationQueue.Items {
    public func list(
        status: LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery.Status? = nil,
        page: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.PaginatedAnnotationQueueItems {
        try await self.contract.annotationQueues.items.list(queueId: self.queueId, LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery(status: status, page: page, limit: limit))
    }

    public func create(
        objectId: String,
        objectType: LangfuseContracts.API.AnnotationQueues.Items.Request.Create.ObjectType,
        status: LangfuseContracts.API.AnnotationQueues.Items.Request.Create.Status? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueueItem {
        try await self.contract.annotationQueues.items.create(
            queueId: self.queueId,
            LangfuseContracts.API.AnnotationQueues.Items.Request.Create(objectId: objectId, objectType: objectType, status: status)
        )
    }
}
