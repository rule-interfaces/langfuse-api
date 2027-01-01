public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct Dashboards: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var dashboards: Langfuse.Path.Unstable.Dashboards { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.Dashboards {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardList {
        try await self.contract.unstable.dashboards.list(LangfuseContracts.API.Unstable.Dashboards.Request.ListQuery(page: page, limit: limit))
    }

    public func create(
        name: String,
        description: String? = nil,
        definition: Langfuse.UnstableDashboardDefinition? = nil,
        filters: [Langfuse.UnstableDashboardWidgetFilter]? = nil,
        defaultDateRange: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboard {
        try await self.contract.unstable.dashboards.create(
            LangfuseContracts.API.Unstable.Dashboards.Request.Create(name: name, description: description, definition: definition, filters: filters, defaultDateRange: defaultDateRange)
        )
    }
}
