public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct Organizations: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var organizations: Langfuse.Path.Unstable.Organizations { .init(contract: contract) }
}
