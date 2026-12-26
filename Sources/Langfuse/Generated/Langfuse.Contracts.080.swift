public import Langfuse_Types

extension Langfuse.Path {
    public struct Comments: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var comments: Langfuse.Path.Comments { .init(contract: contract) }
}

extension Langfuse.Path.Comments {
    public func list(
        page: Int64? = nil,
        limit: Int64? = nil,
        objectType: String? = nil,
        objectId: String? = nil,
        authorUserId: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.GetCommentsResponse {
        try await self.contract.comments.list(LangfuseContracts.API.Comments.Request.ListQuery(page: page, limit: limit, objectType: objectType, objectId: objectId, authorUserId: authorUserId))
    }

    public func create(projectId: String, objectType: String, objectId: String, content: String, authorUserId: String? = nil) async throws(Langfuse.Failure) -> Langfuse.CreateCommentResponse {
        try await self.contract.comments.create(
            LangfuseContracts.API.Comments.Request.Create(projectId: projectId, objectType: objectType, objectId: objectId, content: content, authorUserId: authorUserId)
        )
    }
}
