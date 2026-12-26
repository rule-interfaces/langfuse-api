public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Unstable.Dashboards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Placements: Placements.Interface, Sendable {
        public protocol Interface {
            func create(dashboardId: String, _ request: Langfuse.UnstableCreateDashboardPlacementRequest) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardPlacement
            func update(
                dashboardId: String,
                placementId: String,
                _ request: LangfuseContracts.API.Unstable.Dashboards.Placements.Request.Update
            ) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardPlacement
            func delete(dashboardId: String, placementId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteDashboardPlacementResponse
        }
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Placements: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.Dashboards.Placements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/dashboards"
        \.dashboardId
        "placements"
        HTTP.Body.json(Langfuse.UnstableCreateDashboardPlacementRequest.self)
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Placements.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/unstable/dashboards"
        \.dashboardId
        "placements"
        \.placementId
        HTTP.Body.json(LangfuseContracts.API.Unstable.Dashboards.Placements.Request.Update.self)
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Placements.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/unstable/dashboards"
        \.dashboardId
        "placements"
        \.placementId
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Placements {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.Dashboards.Placements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var x: Int64?
        public var y: Int64?
        public var width: Int64?
        public var height: Int64?

        public init(x: Int64? = nil, y: Int64? = nil, width: Int64? = nil, height: Int64? = nil) {
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}
