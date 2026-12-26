public import Langfuse_Types

extension Langfuse.Path {
    public struct Trace: Sendable {
        package let contract: LangfuseContracts.API
        package let traceId: String
    }
}

extension Langfuse.Path {
    public func trace(_ traceId: String) -> Langfuse.Path.Trace { .init(contract: contract, traceId: traceId) }
}

extension Langfuse.Path.Trace {
    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteTraceResponse { try await self.contract.traces.delete(traceId: self.traceId) }
}
