public import Langfuse_Types

extension Langfuse.Path.Organizations.Models {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let id: String
    }
}

extension Langfuse.Path.Organizations.Models {
    public func callAsFunction(_ id: String) -> Langfuse.Path.Organizations.Models.Item { .init(contract: contract, id: id) }
}

extension Langfuse.Path.Organizations.Models.Item {
    public func get() async throws(Langfuse.Failure) -> Langfuse.OrganizationModel { try await self.contract.organizations.models.get(id: self.id) }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteOrganizationModelResponse { try await self.contract.organizations.models.delete(id: self.id) }
}
