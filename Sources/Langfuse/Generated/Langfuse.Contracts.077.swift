public import Langfuse_Types

extension Langfuse.Path {
    public struct Integrations: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var integrations: Langfuse.Path.Integrations { .init(contract: contract) }
}
