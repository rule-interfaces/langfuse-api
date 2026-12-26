public import Langfuse_Types

extension Langfuse.Path.Project {
    public struct ApiKey: Sendable {
        package let contract: LangfuseContracts.API
        package let projectId: String
        package let apiKeyId: String
    }
}

extension Langfuse.Path.Project {
    public func apiKey(_ apiKeyId: String) -> Langfuse.Path.Project.ApiKey { .init(contract: contract, projectId: projectId, apiKeyId: apiKeyId) }
}

extension Langfuse.Path.Project.ApiKey {
    public func delete() async throws(Langfuse.Failure) -> Langfuse.ApiKeyDeletionResponse { try await self.contract.projects.apiKeys.delete(projectId: self.projectId, apiKeyId: self.apiKeyId) }
}
