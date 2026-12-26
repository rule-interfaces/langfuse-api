public import Langfuse_Types

extension Langfuse.Path.Unstable.Dashboard {
    public struct Placement: Sendable {
        package let contract: LangfuseContracts.API
        package let dashboardId: String
        package let placementId: String
    }
}

extension Langfuse.Path.Unstable.Dashboard {
    public func placement(_ placementId: String) -> Langfuse.Path.Unstable.Dashboard.Placement { .init(contract: contract, dashboardId: dashboardId, placementId: placementId) }
}

extension Langfuse.Path.Unstable.Dashboard.Placement {
    public func update(x: Int64? = nil, y: Int64? = nil, width: Int64? = nil, height: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardPlacement {
        try await self.contract.unstable.dashboards.placements.update(
            dashboardId: self.dashboardId,
            placementId: self.placementId,
            LangfuseContracts.API.Unstable.Dashboards.Placements.Request.Update(x: x, y: y, width: width, height: height)
        )
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteDashboardPlacementResponse {
        try await self.contract.unstable.dashboards.placements.delete(dashboardId: self.dashboardId, placementId: self.placementId)
    }
}
