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
    public struct DashboardWidgets: DashboardWidgets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Unstable.DashboardWidgets.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidgetList
            func create(_ request: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidget
            func get(widgetId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidgetRead
            func update(widgetId: String, _ request: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update) async throws(Langfuse.Failure) -> Langfuse.UnstableDashboardWidget
            func delete(widgetId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteDashboardWidgetResponse
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.DashboardWidgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/dashboard-widgets"
        HTTP.Query.form(LangfuseContracts.API.Unstable.DashboardWidgets.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/dashboard-widgets"
        HTTP.Body.json(LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.self)
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/dashboard-widgets"
        \.widgetId
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/unstable/dashboard-widgets"
        \.widgetId
        HTTP.Body.json(LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.self)
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/unstable/dashboard-widgets"
        \.widgetId
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request {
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

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var view: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.View
        public var dimensions: [Langfuse.UnstableDashboardWidgetDimension]
        public var metrics: [Langfuse.UnstableDashboardWidgetMetric]
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]
        @Named("chartType")
        public var chartType: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.ChartType
        public var description: String?
        @Named("chartConfig")
        public var chartConfig: Langfuse.UnstableDashboardWidgetChartConfigInput?

        public init(
            name: String,
            view: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.View,
            dimensions: [Langfuse.UnstableDashboardWidgetDimension],
            metrics: [Langfuse.UnstableDashboardWidgetMetric],
            filters: [Langfuse.UnstableDashboardWidgetFilter],
            chartType: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.ChartType,
            description: String? = nil,
            chartConfig: Langfuse.UnstableDashboardWidgetChartConfigInput? = nil
        ) {
            self.name = name
            self.view = view
            self.dimensions = dimensions
            self.metrics = metrics
            self.filters = filters
            self.chartType = chartType
            self.description = description
            self.chartConfig = chartConfig
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var view: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.View?
        public var dimensions: [Langfuse.UnstableDashboardWidgetDimension]?
        public var metrics: [Langfuse.UnstableDashboardWidgetMetric]?
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]?
        @Named("chartType")
        public var chartType: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.ChartType?
        @Named("chartConfig")
        public var chartConfig: Langfuse.UnstableDashboardWidgetChartConfigInput?

        public init(
            name: String? = nil,
            description: String? = nil,
            view: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.View? = nil,
            dimensions: [Langfuse.UnstableDashboardWidgetDimension]? = nil,
            metrics: [Langfuse.UnstableDashboardWidgetMetric]? = nil,
            filters: [Langfuse.UnstableDashboardWidgetFilter]? = nil,
            chartType: LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.ChartType? = nil,
            chartConfig: Langfuse.UnstableDashboardWidgetChartConfigInput? = nil
        ) {
            self.name = name
            self.description = description
            self.view = view
            self.dimensions = dimensions
            self.metrics = metrics
            self.filters = filters
            self.chartType = chartType
            self.chartConfig = chartConfig
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.View {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "observations": .observations
            case "scores-numeric": .scoresNumeric
            case "scores-boolean": .scoresBoolean
            case "scores-categorical": .scoresCategorical
            case "billable-units": .billableUnits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .observations: "observations"
        case .scoresNumeric: "scores-numeric"
        case .scoresBoolean: "scores-boolean"
        case .scoresCategorical: "scores-categorical"
        case .billableUnits: "billable-units"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINE_TIME_SERIES": .lineTimeSeries
            case "AREA_TIME_SERIES": .areaTimeSeries
            case "BAR_TIME_SERIES": .barTimeSeries
            case "HORIZONTAL_BAR": .horizontalBar
            case "VERTICAL_BAR": .verticalBar
            case "PIE": .pie
            case "NUMBER": .number
            case "HISTOGRAM": .histogram
            case "PIVOT_TABLE": .pivotTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lineTimeSeries: "LINE_TIME_SERIES"
        case .areaTimeSeries: "AREA_TIME_SERIES"
        case .barTimeSeries: "BAR_TIME_SERIES"
        case .horizontalBar: "HORIZONTAL_BAR"
        case .verticalBar: "VERTICAL_BAR"
        case .pie: "PIE"
        case .number: "NUMBER"
        case .histogram: "HISTOGRAM"
        case .pivotTable: "PIVOT_TABLE"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create {
    public enum View: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case observations
        case scoresNumeric
        case scoresBoolean
        case scoresCategorical
        case billableUnits
        case other(String)
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lineTimeSeries
        case areaTimeSeries
        case barTimeSeries
        case horizontalBar
        case verticalBar
        case pie
        case number
        case histogram
        case pivotTable
        case other(String)
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.View {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "observations": .observations
            case "scores-numeric": .scoresNumeric
            case "scores-boolean": .scoresBoolean
            case "scores-categorical": .scoresCategorical
            case "billable-units": .billableUnits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .observations: "observations"
        case .scoresNumeric: "scores-numeric"
        case .scoresBoolean: "scores-boolean"
        case .scoresCategorical: "scores-categorical"
        case .billableUnits: "billable-units"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINE_TIME_SERIES": .lineTimeSeries
            case "AREA_TIME_SERIES": .areaTimeSeries
            case "BAR_TIME_SERIES": .barTimeSeries
            case "HORIZONTAL_BAR": .horizontalBar
            case "VERTICAL_BAR": .verticalBar
            case "PIE": .pie
            case "NUMBER": .number
            case "HISTOGRAM": .histogram
            case "PIVOT_TABLE": .pivotTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lineTimeSeries: "LINE_TIME_SERIES"
        case .areaTimeSeries: "AREA_TIME_SERIES"
        case .barTimeSeries: "BAR_TIME_SERIES"
        case .horizontalBar: "HORIZONTAL_BAR"
        case .verticalBar: "VERTICAL_BAR"
        case .pie: "PIE"
        case .number: "NUMBER"
        case .histogram: "HISTOGRAM"
        case .pivotTable: "PIVOT_TABLE"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update {
    public enum View: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case observations
        case scoresNumeric
        case scoresBoolean
        case scoresCategorical
        case billableUnits
        case other(String)
    }
}

extension LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lineTimeSeries
        case areaTimeSeries
        case barTimeSeries
        case horizontalBar
        case verticalBar
        case pie
        case number
        case histogram
        case pivotTable
        case other(String)
    }
}
