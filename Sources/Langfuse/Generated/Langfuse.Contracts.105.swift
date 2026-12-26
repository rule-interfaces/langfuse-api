public import Coder
public import IETF_RFC_3339
public import JSON
public import Langfuse_Types

extension Langfuse.Path.Models {
    public struct Item: Sendable {
        package let contract: LangfuseContracts.API
        package let id: String
    }
}

extension Langfuse.Path.Models {
    public func callAsFunction(_ id: String) -> Langfuse.Path.Models.Item { .init(contract: contract, id: id) }
}

extension Langfuse.Path.Models.Item {
    public func get() async throws(Langfuse.Failure) -> Langfuse.Model { try await self.contract.models.get(id: self.id) }

    public func upsert(
        modelName: String,
        matchPattern: String,
        unit: LangfuseContracts.API.Models.Request.Upsert.Unit,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        inputPrice: Double? = nil,
        outputPrice: Double? = nil,
        totalPrice: Double? = nil,
        pricingTiers: [Langfuse.PricingTierInput]? = nil,
        tokenizerId: LangfuseContracts.API.Models.Request.Upsert.TokenizerId? = nil,
        tokenizerConfig: JSON? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.Model {
        try await self.contract.models.upsert(
            id: self.id,
            LangfuseContracts.API.Models.Request.Upsert(
                modelName: modelName,
                matchPattern: matchPattern,
                unit: unit,
                startDate: startDate,
                inputPrice: inputPrice,
                outputPrice: outputPrice,
                totalPrice: totalPrice,
                pricingTiers: pricingTiers,
                tokenizerId: tokenizerId,
                tokenizerConfig: tokenizerConfig
            )
        )
    }

    public func delete() async throws(Langfuse.Failure) { try await self.contract.models.delete(id: self.id) }
}
