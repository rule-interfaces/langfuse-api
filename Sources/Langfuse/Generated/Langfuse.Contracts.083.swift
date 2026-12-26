public import Langfuse_Types

extension Langfuse.Path {
    public struct V2: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var v2: Langfuse.Path.V2 { .init(contract: contract) }
}
