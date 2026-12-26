public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Project {
    public struct ApiKeys: Sendable {
        package let contract: LangfuseContracts.API
        package let projectId: String
    }
}

extension Langfuse.Path.Project {
    public var apiKeys: Langfuse.Path.Project.ApiKeys { .init(contract: contract, projectId: projectId) }
}

extension Langfuse.Path.Project.ApiKeys {
    public func list() async throws(Langfuse.Failure) -> Langfuse.ApiKeyList { try await self.contract.projects.apiKeys.list(projectId: self.projectId) }

    public func create(
        name: String? = nil,
        note: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        role: String? = nil,
        publicKey: String? = nil,
        secretKey: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ApiKeyResponse {
        try await self.contract.projects.apiKeys.create(
            projectId: self.projectId,
            LangfuseContracts.API.Projects.ApiKeys.Request.Create(name: name, note: note, expiresAt: expiresAt, role: role, publicKey: publicKey, secretKey: secretKey)
        )
    }
}
