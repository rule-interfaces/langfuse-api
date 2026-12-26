public import Langfuse_Types

extension Langfuse.Path {
    public struct ScoreConfigs: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var scoreConfigs: Langfuse.Path.ScoreConfigs { .init(contract: contract) }
}

extension Langfuse.Path.ScoreConfigs {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.ScoreConfigs {
        try await self.contract.scoreConfigs.list(LangfuseContracts.API.ScoreConfigs.Request.ListQuery(page: page, limit: limit))
    }

    public func create(
        name: String,
        dataType: LangfuseContracts.API.ScoreConfigs.Request.Create.DataType,
        categories: [Langfuse.ConfigCategory]? = nil,
        minValue: Double? = nil,
        maxValue: Double? = nil,
        description: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ScoreConfig {
        try await self.contract.scoreConfigs.create(
            LangfuseContracts.API.ScoreConfigs.Request.Create(name: name, dataType: dataType, categories: categories, minValue: minValue, maxValue: maxValue, description: description)
        )
    }
}
