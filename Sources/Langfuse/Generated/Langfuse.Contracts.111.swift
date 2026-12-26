public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.V3 {
    public struct Prompts: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V3 {
    public var prompts: Langfuse.Path.V3.Prompts { .init(contract: contract) }
}

extension Langfuse.Path.V3.Prompts {
    public func list(
        name: String? = nil,
        label: String? = nil,
        tag: String? = nil,
        version: Int64? = nil,
        cursor: String? = nil,
        limit: Int64? = nil,
        fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filter: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.PromptMetaListV3Response {
        try await self.contract.v3.prompts.list(
            LangfuseContracts.API.V3.Prompts.Request.ListQuery(
                name: name,
                label: label,
                tag: tag,
                version: version,
                cursor: cursor,
                limit: limit,
                fromUpdatedAt: fromUpdatedAt,
                toUpdatedAt: toUpdatedAt,
                filter: filter
            )
        )
    }
}
