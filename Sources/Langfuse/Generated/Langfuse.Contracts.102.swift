public import Langfuse_Types

extension Langfuse.Path.LlmConnections {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let id: String
    }
}

extension Langfuse.Path.LlmConnections {
    public func callAsFunction(_ id: String) -> Langfuse.Path.LlmConnections.Item { .init(contract: contract, id: id) }
}

extension Langfuse.Path.LlmConnections.Item {
    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteLlmConnectionResponse { try await self.contract.llmConnections.delete(id: self.id) }
}
