public import JSON
public import Langfuse_Types

extension Langfuse.Path.Organizations {
    public struct LlmConnections: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Organizations {
    public var llmConnections: Langfuse.Path.Organizations.LlmConnections { .init(contract: contract) }
}

extension Langfuse.Path.Organizations.LlmConnections {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.PaginatedLlmConnections {
        try await self.contract.organizations.llmConnections.list(LangfuseContracts.API.Organizations.LlmConnections.Request.ListQuery(page: page, limit: limit))
    }

    public func upsert(
        provider: String,
        adapter: LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert.Adapter,
        secretKey: String,
        baseUrl: String? = nil,
        customModels: [String]? = nil,
        withDefaultModels: Bool? = nil,
        extraHeaders: [String: String]? = nil,
        config: JSON? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.LlmConnection {
        try await self.contract.organizations.llmConnections.upsert(
            LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert(
                provider: provider,
                adapter: adapter,
                secretKey: secretKey,
                baseUrl: baseUrl,
                customModels: customModels,
                withDefaultModels: withDefaultModels,
                extraHeaders: extraHeaders,
                config: config
            )
        )
    }
}
