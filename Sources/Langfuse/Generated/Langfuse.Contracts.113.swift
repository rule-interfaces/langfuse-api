public import Langfuse_Types

extension Langfuse.Path {
    public struct Scim: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var scim: Langfuse.Path.Scim { .init(contract: contract) }
}
