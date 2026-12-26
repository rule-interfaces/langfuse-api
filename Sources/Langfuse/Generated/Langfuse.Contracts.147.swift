public import Langfuse_Types

extension Langfuse.Path.AnnotationQueue {
    public struct Assignments: Sendable {
        package let contract: LangfuseContracts.API
        package let queueId: String
    }
}

extension Langfuse.Path.AnnotationQueue {
    public var assignments: Langfuse.Path.AnnotationQueue.Assignments { .init(contract: contract, queueId: queueId) }
}

extension Langfuse.Path.AnnotationQueue.Assignments {
    public func create(userId: String) async throws(Langfuse.Failure) -> Langfuse.CreateAnnotationQueueAssignmentResponse {
        try await self.contract.annotationQueues.assignments.create(queueId: self.queueId, LangfuseContracts.API.AnnotationQueues.Assignments.Request.Create(userId: userId))
    }

    public func delete(userId: String) async throws(Langfuse.Failure) -> Langfuse.DeleteAnnotationQueueAssignmentResponse {
        try await self.contract.annotationQueues.assignments.delete(queueId: self.queueId, LangfuseContracts.API.AnnotationQueues.Assignments.Request.Delete(userId: userId))
    }
}
