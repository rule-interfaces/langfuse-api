public import Langfuse_Types

extension Langfuse.Path.Organizations.LlmConnections {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let id: String
    }
}

extension Langfuse.Path.Organizations.LlmConnections {
    public func callAsFunction(_ id: String) -> Langfuse.Path.Organizations.LlmConnections.Item { .init(contract: contract, id: id) }
}

extension Langfuse.Path.Organizations.LlmConnections.Item {
    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteLlmConnectionResponse { try await self.contract.organizations.llmConnections.delete(id: self.id) }
}
