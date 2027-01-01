import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMultiQueryDisplay: Hashable, Sendable, JSON.Coded {
        @Named("chartType")
        public var chartType: Langfuse.UnstableDashboardMultiQueryDisplay.ChartType
        @Named("defaultSort")
        public var defaultSort: Langfuse.UnstableDashboardWidgetDefaultSort?
        @Named("showValueLabels")
        public var showValueLabels: Bool?
        @Named("rowLimit")
        public var rowLimit: Int64?
        public var bins: Int64?
        public var legend: Bool?
        @Named("hideUnattributedRows")
        public var hideUnattributedRows: Bool?
        @Named("timeBuckets")
        public var timeBuckets: Langfuse.UnstableDashboardMultiQueryDisplay.TimeBuckets?

        public init(
            chartType: Langfuse.UnstableDashboardMultiQueryDisplay.ChartType,
            defaultSort: Langfuse.UnstableDashboardWidgetDefaultSort? = nil,
            showValueLabels: Bool? = nil,
            rowLimit: Int64? = nil,
            bins: Int64? = nil,
            legend: Bool? = nil,
            hideUnattributedRows: Bool? = nil,
            timeBuckets: Langfuse.UnstableDashboardMultiQueryDisplay.TimeBuckets? = nil
        ) {
            self.chartType = chartType
            self.defaultSort = defaultSort
            self.showValueLabels = showValueLabels
            self.rowLimit = rowLimit
            self.bins = bins
            self.legend = legend
            self.hideUnattributedRows = hideUnattributedRows
            self.timeBuckets = timeBuckets
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryDisplay.ChartType {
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

extension Langfuse.UnstableDashboardMultiQueryDisplay.TimeBuckets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "dashboard": .dashboard
            case "hour": .hour
            case "day": .day
            case "week": .week
            case "month": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .dashboard: "dashboard"
        case .hour: "hour"
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryDisplay {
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

extension Langfuse.UnstableDashboardMultiQueryDisplay {
    public enum TimeBuckets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case dashboard
        case hour
        case day
        case week
        case month
        case other(String)
    }
}
