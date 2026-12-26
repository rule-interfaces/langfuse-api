public import Langfuse_Types

extension Langfuse.Path.Skills {
    public struct Files: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Skills {
    public var files: Langfuse.Path.Skills.Files { .init(contract: contract) }
}
