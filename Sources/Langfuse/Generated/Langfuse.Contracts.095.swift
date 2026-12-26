public import Langfuse_Types

extension Langfuse.Path.V2.Prompt {
    public struct Versions: Sendable {
        package let contract: LangfuseContracts.API
        package let promptName: String
    }
}

extension Langfuse.Path.V2.Prompt {
    public var versions: Langfuse.Path.V2.Prompt.Versions { .init(contract: contract, promptName: promptName) }
}
