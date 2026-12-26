public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Metrics: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V2 {
    public var metrics: Langfuse.Path.V2.Metrics { .init(contract: contract) }
}

extension Langfuse.Path.V2.Metrics {
    public func get(query: String) async throws(Langfuse.Failure) -> Langfuse.MetricsV2Response {
        try await self.contract.v2.metrics.get(LangfuseContracts.API.V2.Metrics.Request.GetQuery(query: query))
    }
}
