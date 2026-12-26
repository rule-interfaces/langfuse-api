public import Langfuse_Types

extension Langfuse.Path.Integrations.BlobStorage {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let id: String
    }
}

extension Langfuse.Path.Integrations.BlobStorage {
    public func callAsFunction(_ id: String) -> Langfuse.Path.Integrations.BlobStorage.Item { .init(contract: contract, id: id) }
}

extension Langfuse.Path.Integrations.BlobStorage.Item {
    public func get() async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationStatusResponse { try await self.contract.integrations.blobStorage.get(id: self.id) }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationDeletionResponse { try await self.contract.integrations.blobStorage.delete(id: self.id) }
}
