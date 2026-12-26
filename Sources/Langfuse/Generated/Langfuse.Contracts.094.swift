public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Prompt: Sendable {
        package let contract: LangfuseContracts.API
        package let promptName: String
    }
}

extension Langfuse.Path.V2 {
    public func prompt(_ promptName: String) -> Langfuse.Path.V2.Prompt { .init(contract: contract, promptName: promptName) }
}

extension Langfuse.Path.V2.Prompt {
    public func get(version: Int64? = nil, label: String? = nil, resolve: Bool? = nil) async throws(Langfuse.Failure) -> Langfuse.Prompt {
        try await self.contract.v2.prompts.get(promptName: self.promptName, LangfuseContracts.API.V2.Prompts.Request.GetQuery(version: version, label: label, resolve: resolve))
    }

    public func delete(label: String? = nil, version: Int64? = nil) async throws(Langfuse.Failure) {
        try await self.contract.v2.prompts.delete(promptName: self.promptName, LangfuseContracts.API.V2.Prompts.Request.DeleteQuery(label: label, version: version))
    }
}
