public import Langfuse_Types

extension Langfuse.Path {
    public struct ScoreConfig: Sendable {
        package let contract: LangfuseContracts.API
        package let configId: String
    }
}

extension Langfuse.Path {
    public func scoreConfig(_ configId: String) -> Langfuse.Path.ScoreConfig { .init(contract: contract, configId: configId) }
}

extension Langfuse.Path.ScoreConfig {
    public func get() async throws(Langfuse.Failure) -> Langfuse.ScoreConfig { try await self.contract.scoreConfigs.get(configId: self.configId) }

    public func update(
        isArchived: Bool? = nil,
        name: String? = nil,
        categories: [Langfuse.ConfigCategory]? = nil,
        minValue: Double? = nil,
        maxValue: Double? = nil,
        description: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ScoreConfig {
        try await self.contract.scoreConfigs.update(
            configId: self.configId,
            LangfuseContracts.API.ScoreConfigs.Request.Update(isArchived: isArchived, name: name, categories: categories, minValue: minValue, maxValue: maxValue, description: description)
        )
    }
}
