public import Langfuse_Types

extension Langfuse.Path.Organizations {
    public struct Models: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Organizations {
    public var models: Langfuse.Path.Organizations.Models { .init(contract: contract) }
}

extension Langfuse.Path.Organizations.Models {
    public func list(
        page: Int64? = nil,
        limit: Int64? = nil,
        scope: LangfuseContracts.API.Organizations.Models.Request.ListQuery.Scope? = nil,
        search: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.PaginatedOrganizationModels {
        try await self.contract.organizations.models.list(LangfuseContracts.API.Organizations.Models.Request.ListQuery(page: page, limit: limit, scope: scope, search: search))
    }

    public func upsert(modelName: String, matchPattern: String, pricingTiers: [Langfuse.PricingTierInput]) async throws(Langfuse.Failure) -> Langfuse.OrganizationModel {
        try await self.contract.organizations.models.upsert(LangfuseContracts.API.Organizations.Models.Request.Upsert(modelName: modelName, matchPattern: matchPattern, pricingTiers: pricingTiers))
    }
}
