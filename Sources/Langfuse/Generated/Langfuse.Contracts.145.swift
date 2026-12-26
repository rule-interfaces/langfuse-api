public import Langfuse_Types

extension Langfuse.Path {
    public struct AnnotationQueue: Sendable {
        package let contract: LangfuseContracts.API
        package let queueId: String
    }
}

extension Langfuse.Path {
    public func annotationQueue(_ queueId: String) -> Langfuse.Path.AnnotationQueue { .init(contract: contract, queueId: queueId) }
}

extension Langfuse.Path.AnnotationQueue {
    public func get() async throws(Langfuse.Failure) -> Langfuse.AnnotationQueue { try await self.contract.annotationQueues.get(queueId: self.queueId) }
}
