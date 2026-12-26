public import Langfuse_Types

extension Langfuse.Path.DatasetItems {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let id: String
    }
}

extension Langfuse.Path.DatasetItems {
    public func callAsFunction(_ id: String) -> Langfuse.Path.DatasetItems.Item { .init(contract: contract, id: id) }
}

extension Langfuse.Path.DatasetItems.Item {
    public func get() async throws(Langfuse.Failure) -> Langfuse.DatasetItem { try await self.contract.datasetItems.get(id: self.id) }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteDatasetItemResponse { try await self.contract.datasetItems.delete(id: self.id) }
}
