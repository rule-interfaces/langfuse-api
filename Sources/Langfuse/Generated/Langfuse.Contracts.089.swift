public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Prompts: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V2 {
    public var prompts: Langfuse.Path.V2.Prompts { .init(contract: contract) }
}

extension Langfuse.Path.V2.Prompts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        name: String? = nil,
        label: String? = nil,
        tag: String? = nil,
        page: Int64? = nil,
        limit: Int64? = nil,
        fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filter: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.PromptMetaListResponse {
        try await self.contract.v2.prompts.list(
            LangfuseContracts.API.V2.Prompts.Request.ListQuery(name: name, label: label, tag: tag, page: page, limit: limit, fromUpdatedAt: fromUpdatedAt, toUpdatedAt: toUpdatedAt, filter: filter)
        )
    }

    public func create(_ request: Langfuse.CreatePromptRequest) async throws(Langfuse.Failure) -> Langfuse.Prompt { try await self.contract.v2.prompts.create(request) }
}
