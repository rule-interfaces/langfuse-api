public import Langfuse_Types

extension Langfuse.Path {
    public struct Traces: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var traces: Langfuse.Path.Traces { .init(contract: contract) }
}

extension Langfuse.Path.Traces {
    public func delete(traceIds: [String]) async throws(Langfuse.Failure) -> Langfuse.DeleteTraceResponse {
        try await self.contract.traces.delete(LangfuseContracts.API.Traces.Request.DeleteRequest(traceIds: traceIds))
    }
}
