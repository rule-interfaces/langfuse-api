public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct DashboardWidgets: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var dashboardWidgets: Langfuse.Path.Unstable.DashboardWidgets { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.DashboardWidgets {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidgetList {
        try await self.contract.unstable.dashboardWidgets.list(LangfuseContracts.API.Unstable.DashboardWidgets.Request.ListQuery(page: page, limit: limit))
    }

    public func create(
        name: String,
        view: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.View,
        dimensions: [Langfuse.UnstableDashboardWidgetDimension],
        metrics: [Langfuse.UnstableDashboardWidgetMetric],
        filters: [Langfuse.UnstableDashboardWidgetFilter],
        chartType: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.ChartType,
        description: String? = nil,
        chartConfig: Langfuse.UnstableDashboardWidgetChartConfigInput? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidget {
        try await self.contract.unstable.dashboardWidgets.create(
            LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create(
                name: name,
                view: view,
                dimensions: dimensions,
                metrics: metrics,
                filters: filters,
                chartType: chartType,
                description: description,
                chartConfig: chartConfig
            )
        )
    }
}
