public import Langfuse_Types

extension Langfuse.Path {
    public struct Skill: Sendable {
        package let contract: LangfuseContracts.API
        package let skillName: String
    }
}

extension Langfuse.Path {
    public func skill(_ skillName: String) -> Langfuse.Path.Skill { .init(contract: contract, skillName: skillName) }
}

extension Langfuse.Path.Skill {
    public func get(version: Int64? = nil, label: String? = nil, includeContent: Bool? = nil) async throws(Langfuse.Failure) -> Langfuse.SkillVersion {
        try await self.contract.skills.get(skillName: self.skillName, LangfuseContracts.API.Skills.Request.GetQuery(version: version, label: label, includeContent: includeContent))
    }

    public func update(tags: [String]) async throws(Langfuse.Failure) -> Langfuse.SkillVersion {
        try await self.contract.skills.update(skillName: self.skillName, LangfuseContracts.API.Skills.Request.Update(tags: tags))
    }
}
