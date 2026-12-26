public import Langfuse_Types

extension Langfuse.Path.Skill {
    public struct Version: Sendable {
        package let contract: LangfuseContracts.API
        package let skillName: String
        package let skillVersion: Int64
    }
}

extension Langfuse.Path.Skill {
    public func version(_ skillVersion: Int64) -> Langfuse.Path.Skill.Version { .init(contract: contract, skillName: skillName, skillVersion: skillVersion) }
}

extension Langfuse.Path.Skill.Version {
    public func update(labels: [String]) async throws(Langfuse.Failure) -> Langfuse.SkillVersion {
        try await self.contract.skills.versions.update(skillName: self.skillName, skillVersion: self.skillVersion, LangfuseContracts.API.Skills.Versions.Request.Update(labels: labels))
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeleteSkillVersionResponse {
        try await self.contract.skills.versions.delete(skillName: self.skillName, skillVersion: self.skillVersion)
    }
}
