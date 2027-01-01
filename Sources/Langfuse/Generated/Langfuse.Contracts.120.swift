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
        displayName: String,
        excludedAttributes: String? = nil,
        schemas: [String]? = nil,
        externalId: String? = nil,
        members: [Langfuse.ScimGroupMemberReference]? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ScimGroup {
        try await self.contract.scim.groups.replace(
            groupId: self.groupId,
            LangfuseContracts.API.Scim.Groups.Request.ReplaceQuery(excludedAttributes: excludedAttributes),
            LangfuseContracts.API.Scim.Groups.Request.Replace(displayName: displayName, schemas: schemas, externalId: externalId, members: members)
        )
    }

    public func update(schemas: [String], operations: [Langfuse.ScimPatchOperation], excludedAttributes: String? = nil) async throws(Langfuse.Failure) -> Langfuse.ScimGroup {
        try await self.contract.scim.groups.update(
            groupId: self.groupId,
            LangfuseContracts.API.Scim.Groups.Request.UpdateQuery(excludedAttributes: excludedAttributes),
            LangfuseContracts.API.Scim.Groups.Request.Update(schemas: schemas, operations: operations)
        )
    }

    public func delete() async throws(Langfuse.Failure) -> JSON { try await self.contract.scim.groups.delete(groupId: self.groupId) }
}
