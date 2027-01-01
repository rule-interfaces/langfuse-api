import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboards: Dashboards.Interface, Sendable {
        public protocol Interface {
            var placements: LangfuseContracts.API.Unstable.Dashboards.Placements { get }
            func list(_ query: LangfuseContracts.API.Unstable.Dashboards.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardList
            func create(_ request: LangfuseContracts.API.Unstable.Dashboards.Request.Create) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboard
            func get(dashboardId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboard
            func update(dashboardId: String, _ request: LangfuseContracts.API.Unstable.Dashboards.Request.Update) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboard
            func delete(dashboardId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteDashboardResponse
        }
    }
}

extension LangfuseContracts.API.Unstable.Dashboards: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.Dashboards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/dashboards"
        HTTP.Query.form(LangfuseContracts.API.Unstable.Dashboards.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/dashboards"
        HTTP.Body.json(LangfuseContracts.API.Unstable.Dashboards.Request.Create.self)
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/dashboards"
        \.dashboardId
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/unstable/dashboards"
        \.dashboardId
        HTTP.Body.json(LangfuseContracts.API.Unstable.Dashboards.Request.Update.self)
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/unstable/dashboards"
        \.dashboardId
    }
}

extension LangfuseContracts.API.Unstable.Dashboards {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.Dashboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var definition: Langfuse.UnstableDashboardDefinition?
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]?
        @Named("defaultDateRange")
        public var defaultDateRange: String?

        public init(
            name: String,
            description: String? = nil,
            definition: Langfuse.UnstableDashboardDefinition? = nil,
            filters: [Langfuse.UnstableDashboardWidgetFilter]? = nil,
            defaultDateRange: String? = nil
        ) {
            self.name = name
            self.description = description
            self.definition = definition
            self.filters = filters
            self.defaultDateRange = defaultDateRange
        }
    }
}

extension LangfuseContracts.API.Unstable.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var definition: Langfuse.UnstableDashboardDefinition?
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]?
        @Named("defaultDateRange")
        public var defaultDateRange: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            definition: Langfuse.UnstableDashboardDefinition? = nil,
            filters: [Langfuse.UnstableDashboardWidgetFilter]? = nil,
            defaultDateRange: String? = nil
        ) {
            self.name = name
            self.description = description
            self.definition = definition
            self.filters = filters
            self.defaultDateRange = defaultDateRange
        }
    }
}
