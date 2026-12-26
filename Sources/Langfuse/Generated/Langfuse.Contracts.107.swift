public import Langfuse_Types

extension Langfuse.Path.Otel {
    public struct V1: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Otel {
    public var v1: Langfuse.Path.Otel.V1 { .init(contract: contract) }
}
