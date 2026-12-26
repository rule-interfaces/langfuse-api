public import Langfuse_Types

extension Langfuse.Path.Organizations {
    public struct Memberships: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Organizations {
    public var memberships: Langfuse.Path.Organizations.Memberships { .init(contract: contract) }
}

extension Langfuse.Path.Organizations.Memberships {
    public func list(email: String? = nil) async throws(Langfuse.Failure) -> Langfuse.MembershipsResponse {
        try await self.contract.organizations.memberships.list(LangfuseContracts.API.Organizations.Memberships.Request.ListQuery(email: email))
    }

    public func upsert(userId: String, role: LangfuseContracts.API.Organizations.Memberships.Request.Upsert.Role) async throws(Langfuse.Failure) -> Langfuse.MembershipResponse {
        try await self.contract.organizations.memberships.upsert(LangfuseContracts.API.Organizations.Memberships.Request.Upsert(userId: userId, role: role))
    }

    public func delete(userId: String) async throws(Langfuse.Failure) -> Langfuse.MembershipDeletionResponse {
        try await self.contract.organizations.memberships.delete(LangfuseContracts.API.Organizations.Memberships.Request.Delete(userId: userId))
    }
}
