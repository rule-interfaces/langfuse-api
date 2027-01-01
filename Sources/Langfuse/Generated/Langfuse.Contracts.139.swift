public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct Dashboard: Sendable {
        package let contract: LangfuseContracts.API
        package let dashboardId: String
    }
}

extension Langfuse.Path.Unstable {
    public func dashboard(_ dashboardId: String) -> Langfuse.Path.Unstable.Dashboard { .init(contract: contract, dashboardId: dashboardId) }
}

extension Langfuse.Path.Unstable.Dashboard {
    public func get() async throws(Langfuse.Failure) -> Langfuse.UnstableDashboard { try await self.contract.unstable.dashboards.get(dashboardId: self.dashboardId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        definition: Langfuse.UnstableDashboardDefinition? = nil,
        filters: [Langfuse.UnstableDashboardWidgetFilter]? = nil,
        defaultDateRange: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboard {
        try await self.contract.unstable.dashboards.update(
            dashboardId: self.dashboardId,
            LangfuseContracts.API.Unstable.Dashboards.Request.Update(name: name, description: description, definition: definition, filters: filters, defaultDateRange: defaultDateRange)
        )
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteDashboardResponse { try await self.contract.unstable.dashboards.delete(dashboardId: self.dashboardId) }
}
