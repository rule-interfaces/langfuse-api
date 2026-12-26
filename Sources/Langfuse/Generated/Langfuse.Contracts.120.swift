public import JSON
public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct Group: Sendable {
        package let contract: LangfuseContracts.API
        package let groupId: String
    }
}

extension Langfuse.Path.Scim {
    public func group(_ groupId: String) -> Langfuse.Path.Scim.Group { .init(contract: contract, groupId: groupId) }
}

extension Langfuse.Path.Scim.Group {
    public func get(excludedAttributes: String? = nil) async throws(Langfuse.Failure) -> Langfuse.ScimGroup {
        try await self.contract.scim.groups.get(groupId: self.groupId, LangfuseContracts.API.Scim.Groups.Request.GetQuery(excludedAttributes: excludedAttributes))
    }

    public func replace(
        _ query: LangfuseContracts.API.Scim.Groups.Request.ReplaceQuery,
        _ request: LangfuseContracts.API.Scim.Groups.Request.Replace
    ) async throws(Langfuse.Failure) -> Langfuse.ScimGroup {
        try await self.contract.scim.groups.replace(groupId: self.groupId, query, request)
    }

    public func update(
        _ query: LangfuseContracts.API.Scim.Groups.Request.UpdateQuery,
        _ request: LangfuseContracts.API.Scim.Groups.Request.Update
    ) async throws(Langfuse.Failure) -> Langfuse.ScimGroup {
        try await self.contract.scim.groups.update(groupId: self.groupId, query, request)
    }

    public func delete() async throws(Langfuse.Failure) -> JSON { try await self.contract.scim.groups.delete(groupId: self.groupId) }
}
