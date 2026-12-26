public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct DashboardWidget: Sendable {
        package let contract: LangfuseContracts.API
        package let widgetId: String
    }
}

extension Langfuse.Path.Unstable {
    public func dashboardWidget(_ widgetId: String) -> Langfuse.Path.Unstable.DashboardWidget { .init(contract: contract, widgetId: widgetId) }
}

extension Langfuse.Path.Unstable.DashboardWidget {
    public func get() async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidgetRead { try await self.contract.unstable.dashboardWidgets.get(widgetId: self.widgetId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        view: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.View? = nil,
        dimensions: [Langfuse.UnstableDashboardWidgetDimension]? = nil,
        metrics: [Langfuse.UnstableDashboardWidgetMetric]? = nil,
        filters: [Langfuse.UnstableDashboardWidgetFilter]? = nil,
        chartType: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.ChartType? = nil,
        chartConfig: Langfuse.UnstableDashboardWidgetChartConfigInput? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidget {
        try await self.contract.unstable.dashboardWidgets.update(
            widgetId: self.widgetId,
            LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update(
                name: name,
                description: description,
                view: view,
                dimensions: dimensions,
                metrics: metrics,
                filters: filters,
                chartType: chartType,
                chartConfig: chartConfig
            )
        )
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteDashboardWidgetResponse { try await self.contract.unstable.dashboardWidgets.delete(widgetId: self.widgetId) }
}
