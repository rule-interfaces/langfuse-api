public import Langfuse_Types

extension Langfuse.Path {
    public struct Health: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var health: Langfuse.Path.Health { .init(contract: contract) }
}

extension Langfuse.Path.Health {
    public func get() async throws(Langfuse.Failure) -> Langfuse.HealthResponse { try await self.contract.health.get() }
}
