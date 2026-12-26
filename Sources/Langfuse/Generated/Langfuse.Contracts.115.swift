public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct ResourceTypes: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Scim {
    public var resourceTypes: Langfuse.Path.Scim.ResourceTypes { .init(contract: contract) }
}

extension Langfuse.Path.Scim.ResourceTypes {
    public func list() async throws(Langfuse.Failure) -> Langfuse.ResourceTypesResponse { try await self.contract.scim.resourceTypes.list() }
}
