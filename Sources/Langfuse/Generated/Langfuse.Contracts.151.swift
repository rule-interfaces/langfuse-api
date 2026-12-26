public import JSON
public import Langfuse_Types

extension Langfuse.Path {
    public struct Project: Sendable {
        package let contract: LangfuseContracts.API
        package let projectId: String
    }
}

extension Langfuse.Path {
    public func project(_ projectId: String) -> Langfuse.Path.Project { .init(contract: contract, projectId: projectId) }
}

extension Langfuse.Path.Project {
    public func update(name: String, metadata: JSON? = nil, retention: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.Project {
        try await self.contract.projects.update(projectId: self.projectId, LangfuseContracts.API.Projects.Request.Update(name: name, metadata: metadata, retention: retention))
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.ProjectDeletionResponse { try await self.contract.projects.delete(projectId: self.projectId) }
}
