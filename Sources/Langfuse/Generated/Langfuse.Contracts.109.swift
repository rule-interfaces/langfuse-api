public import JSON
public import Langfuse_Types

extension Langfuse.Path {
    public struct Projects: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var projects: Langfuse.Path.Projects { .init(contract: contract) }
}

extension Langfuse.Path.Projects {
    public func get() async throws(Langfuse.Failure) -> Langfuse.Projects { try await self.contract.projects.get() }

    public func create(name: String, retention: Int64, metadata: JSON? = nil) async throws(Langfuse.Failure) -> Langfuse.Project {
        try await self.contract.projects.create(LangfuseContracts.API.Projects.Request.Create(name: name, retention: retention, metadata: metadata))
    }
}
