public import Langfuse_Types

extension Langfuse.Path {
    public struct Unstable: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var unstable: Langfuse.Path.Unstable { .init(contract: contract) }
}
