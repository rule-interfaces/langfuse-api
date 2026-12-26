public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct Groups: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Scim {
    public var groups: Langfuse.Path.Scim.Groups { .init(contract: contract) }
}

extension Langfuse.Path.Scim.Groups {
    public func list(filter: String? = nil, startIndex: Int64? = nil, count: Int64? = nil, excludedAttributes: String? = nil) async throws(Langfuse.Failure) -> Langfuse.ScimGroupsListResponse {
        try await self.contract.scim.groups.list(LangfuseContracts.API.Scim.Groups.Request.ListQuery(filter: filter, startIndex: startIndex, count: count, excludedAttributes: excludedAttributes))
    }

    public func create(
        displayName: String,
        schemas: [String]? = nil,
        externalId: String? = nil,
        members: [Langfuse.ScimGroupMemberReference]? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ScimGroup {
        try await self.contract.scim.groups.create(LangfuseContracts.API.Scim.Groups.Request.Create(displayName: displayName, schemas: schemas, externalId: externalId, members: members))
    }
}
