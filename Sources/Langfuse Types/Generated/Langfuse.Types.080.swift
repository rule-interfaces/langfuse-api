import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetChartConfigInput: Hashable, Sendable, JSON.Coded {
        public var type: Langfuse.UnstableDashboardWidgetChartConfigInput.TypeValue?
        public var rowLimit: Int64?
        public var showValueLabels: Bool?
        public var bins: Int64?
        @Named("defaultSort")
        public var defaultSort: Langfuse.UnstableDashboardWidgetDefaultSort?
        public var thresholds: [Langfuse.UnstableDashboardWidgetChartThreshold]?
        @Named("yScale")
        public var yScale: Langfuse.UnstableDashboardWidgetChartConfigInput.YScale?

        public init(
            type: Langfuse.UnstableDashboardWidgetChartConfigInput.TypeValue? = nil,
            rowLimit: Int64? = nil,
            showValueLabels: Bool? = nil,
            bins: Int64? = nil,
            defaultSort: Langfuse.UnstableDashboardWidgetDefaultSort? = nil,
            thresholds: [Langfuse.UnstableDashboardWidgetChartThreshold]? = nil,
            yScale: Langfuse.UnstableDashboardWidgetChartConfigInput.YScale? = nil
        ) {
            self.type = type
            self.rowLimit = rowLimit
            self.showValueLabels = showValueLabels
            self.bins = bins
            self.defaultSort = defaultSort
            self.thresholds = thresholds
            self.yScale = yScale
        }
    }
}

extension Langfuse.UnstableDashboardWidgetChartConfigInput.TypeValue {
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

extension Langfuse.UnstableDashboardWidgetChartConfigInput.YScale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linear": .linear
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linear: "linear"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardWidgetChartConfigInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Langfuse.UnstableDashboardWidgetChartConfigInput {
    public enum YScale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case log
        case other(String)
    }
}
