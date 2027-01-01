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
    public func create(resourceSpans: [Langfuse.OtelResourceSpan], xLangfuseIngestionVersion: String? = nil) async throws(Langfuse.Failure) -> JSON {
        try await self.contract.otel.v1.traces.create(
            LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders(xLangfuseIngestionVersion: xLangfuseIngestionVersion),
            LangfuseContracts.API.Otel.V1.Traces.Request.Create(resourceSpans: resourceSpans)
        )
    }
}
