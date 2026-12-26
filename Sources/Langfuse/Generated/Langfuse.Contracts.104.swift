public import Coder
public import IETF_RFC_3339
public import JSON
public import Langfuse_Types

extension Langfuse.Path {
    public struct Models: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var models: Langfuse.Path.Models { .init(contract: contract) }
}

extension Langfuse.Path.Models {
    public func list(page: Int64? = nil, limit: Int64? = nil, scope: LangfuseContracts.API.Models.Request.ListQuery.Scope? = nil) async throws(Langfuse.Failure) -> Langfuse.PaginatedModels {
        try await self.contract.models.list(LangfuseContracts.API.Models.Request.ListQuery(page: page, limit: limit, scope: scope))
    }

    public func create(
        modelName: String,
        matchPattern: String,
        unit: LangfuseContracts.API.Models.Request.Create.Unit,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        inputPrice: Double? = nil,
        outputPrice: Double? = nil,
        totalPrice: Double? = nil,
        pricingTiers: [Langfuse.PricingTierInput]? = nil,
        tokenizerId: LangfuseContracts.API.Models.Request.Create.TokenizerId? = nil,
        tokenizerConfig: JSON? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.Model {
        try await self.contract.models.create(
            LangfuseContracts.API.Models.Request.Create(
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
}
