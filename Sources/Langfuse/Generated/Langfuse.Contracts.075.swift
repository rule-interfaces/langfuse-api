public import Langfuse_Types

extension Langfuse.Path.Organizations {
    public struct Projects: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Organizations {
    public var projects: Langfuse.Path.Organizations.Projects { .init(contract: contract) }
}

extension Langfuse.Path.Organizations.Projects {
    public func list() async throws(Langfuse.Failure) -> Langfuse.OrganizationProjectsResponse { try await self.contract.organizations.projects.list() }
}
