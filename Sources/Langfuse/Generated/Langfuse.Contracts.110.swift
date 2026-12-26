public import Langfuse_Types

extension Langfuse.Path {
    public struct V3: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var v3: Langfuse.Path.V3 { .init(contract: contract) }
}
