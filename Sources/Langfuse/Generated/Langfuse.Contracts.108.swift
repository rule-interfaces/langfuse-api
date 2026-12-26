public import JSON
public import Langfuse_Types

extension Langfuse.Path.Otel.V1 {
    public struct Traces: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Otel.V1 {
    public var traces: Langfuse.Path.Otel.V1.Traces { .init(contract: contract) }
}

extension Langfuse.Path.Otel.V1.Traces {
    public func create(_ headers: LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders, _ request: LangfuseContracts.API.Otel.V1.Traces.Request.Create) async throws(Langfuse.Failure) -> JSON {
        try await self.contract.otel.v1.traces.create(headers, request)
    }
}
