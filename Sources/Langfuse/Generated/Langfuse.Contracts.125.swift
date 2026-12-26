public import Langfuse_Types

extension Langfuse.Path.Skills.Files {
    public struct Content: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Skills.Files {
    public var content: Langfuse.Path.Skills.Files.Content { .init(contract: contract) }
}

extension Langfuse.Path.Skills.Files.Content {
    public func get(sha256Hashes: String) async throws(Langfuse.Failure) -> Langfuse.SkillFileContentsResponse {
        try await self.contract.skills.files.content.get(LangfuseContracts.API.Skills.Files.Content.Request.GetQuery(sha256Hashes: sha256Hashes))
    }
}
