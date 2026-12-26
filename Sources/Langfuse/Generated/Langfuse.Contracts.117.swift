public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct Users: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Scim {
    public var users: Langfuse.Path.Scim.Users { .init(contract: contract) }
}

extension Langfuse.Path.Scim.Users {
    public func list(filter: String? = nil, startIndex: Int64? = nil, count: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.ScimUsersListResponse {
        try await self.contract.scim.users.list(LangfuseContracts.API.Scim.Users.Request.ListQuery(filter: filter, startIndex: startIndex, count: count))
    }

    public func create(
        userName: String,
        name: Langfuse.ScimName,
        emails: [Langfuse.ScimEmail]? = nil,
        active: Bool? = nil,
        password: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ScimUser {
        try await self.contract.scim.users.create(LangfuseContracts.API.Scim.Users.Request.Create(userName: userName, name: name, emails: emails, active: active, password: password))
    }
}
