public import Langfuse_Types

extension Langfuse.Path {
    public struct Otel: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var otel: Langfuse.Path.Otel { .init(contract: contract) }
}
