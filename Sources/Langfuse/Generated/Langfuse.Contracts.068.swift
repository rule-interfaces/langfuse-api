public import Langfuse_Types

extension Langfuse.Path {
    public struct Organizations: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var organizations: Langfuse.Path.Organizations { .init(contract: contract) }
}
