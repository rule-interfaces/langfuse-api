public import Langfuse_Types

extension Langfuse.Path.Skill {
    public struct Versions: Sendable {
        package let contract: LangfuseContracts.API
        package let skillName: String
    }
}

extension Langfuse.Path.Skill {
    public var versions: Langfuse.Path.Skill.Versions { .init(contract: contract, skillName: skillName) }
}
