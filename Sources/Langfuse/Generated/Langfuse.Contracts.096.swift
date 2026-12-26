public import Langfuse_Types

extension Langfuse.Path.V2.Prompt {
    public struct Version: Sendable {
        package let contract: LangfuseContracts.API
        package let promptName: String
        package let version: Int64
    }
}

extension Langfuse.Path.V2.Prompt {
    public func version(_ version: Int64) -> Langfuse.Path.V2.Prompt.Version { .init(contract: contract, promptName: promptName, version: version) }
}

extension Langfuse.Path.V2.Prompt.Version {
    public func update(newLabels: [String]? = nil, removeLabels: [String]? = nil) async throws(Langfuse.Failure) -> Langfuse.Prompt {
        try await self.contract.v2.prompts.versions.update(
            promptName: self.promptName,
            version: self.version,
            LangfuseContracts.API.V2.Prompts.Versions.Request.Update(newLabels: newLabels, removeLabels: removeLabels)
        )
    }
}
