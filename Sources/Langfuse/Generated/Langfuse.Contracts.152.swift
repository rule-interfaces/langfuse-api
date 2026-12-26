public import Langfuse_Types

extension Langfuse.Path.Project {
    public struct Memberships: Sendable {
        package let contract: LangfuseContracts.API
        package let projectId: String
    }
}

extension Langfuse.Path.Project {
    public var memberships: Langfuse.Path.Project.Memberships { .init(contract: contract, projectId: projectId) }
}

extension Langfuse.Path.Project.Memberships {
    public func list() async throws(Langfuse.Failure) -> Langfuse.MembershipsResponse { try await self.contract.projects.memberships.list(projectId: self.projectId) }

    public func upsert(userId: String, role: LangfuseContracts.API.Projects.Memberships.Request.Upsert.Role) async throws(Langfuse.Failure) -> Langfuse.MembershipResponse {
        try await self.contract.projects.memberships.upsert(projectId: self.projectId, LangfuseContracts.API.Projects.Memberships.Request.Upsert(userId: userId, role: role))
    }

    public func delete(userId: String) async throws(Langfuse.Failure) -> Langfuse.MembershipDeletionResponse {
        try await self.contract.projects.memberships.delete(projectId: self.projectId, LangfuseContracts.API.Projects.Memberships.Request.Delete(userId: userId))
    }
}
