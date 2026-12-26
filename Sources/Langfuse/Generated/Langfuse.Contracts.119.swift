public import JSON
public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct User: Sendable {
        package let contract: LangfuseContracts.API
        package let userId: String
    }
}

extension Langfuse.Path.Scim {
    public func user(_ userId: String) -> Langfuse.Path.Scim.User { .init(contract: contract, userId: userId) }
}

extension Langfuse.Path.Scim.User {
    public func get() async throws(Langfuse.Failure) -> Langfuse.ScimUser { try await self.contract.scim.users.get(userId: self.userId) }

    public func replace(schemas: [String], active: Bool? = nil, roles: [String]? = nil) async throws(Langfuse.Failure) -> Langfuse.ScimUser {
        try await self.contract.scim.users.replace(userId: self.userId, LangfuseContracts.API.Scim.Users.Request.Replace(schemas: schemas, active: active, roles: roles))
    }

    public func update(schemas: [String], operations: [Langfuse.ScimPatchOperation]) async throws(Langfuse.Failure) -> Langfuse.ScimUser {
        try await self.contract.scim.users.update(userId: self.userId, LangfuseContracts.API.Scim.Users.Request.Update(schemas: schemas, operations: operations))
    }

    public func delete() async throws(Langfuse.Failure) -> JSON { try await self.contract.scim.users.delete(userId: self.userId) }
}
