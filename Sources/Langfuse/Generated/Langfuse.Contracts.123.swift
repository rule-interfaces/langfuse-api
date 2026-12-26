public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path {
    public struct Skills: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var skills: Langfuse.Path.Skills { .init(contract: contract) }
}

extension Langfuse.Path.Skills {
    public func list(
        name: String? = nil,
        search: String? = nil,
        tag: String? = nil,
        page: Int64? = nil,
        limit: Int64? = nil,
        fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.SkillMetaListResponse {
        try await self.contract.skills.list(
            LangfuseContracts.API.Skills.Request.ListQuery(name: name, search: search, tag: tag, page: page, limit: limit, fromUpdatedAt: fromUpdatedAt, toUpdatedAt: toUpdatedAt)
        )
    }

    public func create(files: [Langfuse.SkillVersionFileCreateInput], commitMessage: String? = nil) async throws(Langfuse.Failure) -> Langfuse.SkillVersion {
        try await self.contract.skills.create(LangfuseContracts.API.Skills.Request.Create(files: files, commitMessage: commitMessage))
    }
}
