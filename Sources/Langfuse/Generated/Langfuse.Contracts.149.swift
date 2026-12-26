public import Langfuse_Types

extension Langfuse.Path {
    public struct Comment: Sendable {
        package let contract: LangfuseContracts.API
        package let commentId: String
    }
}

extension Langfuse.Path {
    public func comment(_ commentId: String) -> Langfuse.Path.Comment { .init(contract: contract, commentId: commentId) }
}

extension Langfuse.Path.Comment {
    public func get() async throws(Langfuse.Failure) -> Langfuse.Comment { try await self.contract.comments.get(commentId: self.commentId) }
}
