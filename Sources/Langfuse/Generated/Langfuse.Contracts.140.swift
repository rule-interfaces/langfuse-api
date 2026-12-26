public import Langfuse_Types

extension Langfuse.Path.Unstable.Dashboard {
    public struct Placements: Sendable {
        package let contract: LangfuseContracts.API
        package let dashboardId: String
    }
}

extension Langfuse.Path.Unstable.Dashboard {
    public var placements: Langfuse.Path.Unstable.Dashboard.Placements { .init(contract: contract, dashboardId: dashboardId) }
}

extension Langfuse.Path.Unstable.Dashboard.Placements {
    public func create(_ request: Langfuse.UnstableCreateDashboardPlacementRequest) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardPlacement {
        try await self.contract.unstable.dashboards.placements.create(dashboardId: self.dashboardId, request)
    }
}
