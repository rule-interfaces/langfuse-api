public import Langfuse_Types

extension Langfuse.Path.AnnotationQueue {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let queueId: String
        package let itemId: String
    }
}

extension Langfuse.Path.AnnotationQueue {
    public func item(_ itemId: String) -> Langfuse.Path.AnnotationQueue.Item { .init(contract: contract, queueId: queueId, itemId: itemId) }
}

extension Langfuse.Path.AnnotationQueue.Item {
    public func get() async throws(Langfuse.Failure) -> Langfuse.AnnotationQueueItem { try await self.contract.annotationQueues.items.get(queueId: self.queueId, itemId: self.itemId) }

    public func update(status: LangfuseContracts.API.AnnotationQueues.Items.Request.Update.Status? = nil) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueueItem {
        try await self.contract.annotationQueues.items.update(queueId: self.queueId, itemId: self.itemId, LangfuseContracts.API.AnnotationQueues.Items.Request.Update(status: status))
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteAnnotationQueueItemResponse {
        try await self.contract.annotationQueues.items.delete(queueId: self.queueId, itemId: self.itemId)
    }
}
