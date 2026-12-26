public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidget: Hashable, Sendable, JSON.Coded {
        public var view: Langfuse.UnstableDashboardWidget.View
        @Named("chartType")
        public var chartType: Langfuse.UnstableDashboardWidget.ChartType
        public var dimensions: [Langfuse.UnstableDashboardWidgetDimension]
        public var metrics: [Langfuse.UnstableDashboardWidgetMetric]
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]
        @Named("chartConfig")
        public var chartConfig: Langfuse.UnstableDashboardWidgetChartConfig
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var description: String
        public var definition: Langfuse.UnstableWidgetDefinition?
        public var invalid: Bool?
        public var revision: Int64?

        public init(
            view: Langfuse.UnstableDashboardWidget.View,
            chartType: Langfuse.UnstableDashboardWidget.ChartType,
            dimensions: [Langfuse.UnstableDashboardWidgetDimension],
            metrics: [Langfuse.UnstableDashboardWidgetMetric],
            filters: [Langfuse.UnstableDashboardWidgetFilter],
            chartConfig: Langfuse.UnstableDashboardWidgetChartConfig,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            description: String,
            definition: Langfuse.UnstableWidgetDefinition? = nil,
            invalid: Bool? = nil,
            revision: Int64? = nil
        ) {
            self.view = view
            self.chartType = chartType
            self.dimensions = dimensions
            self.metrics = metrics
            self.filters = filters
            self.chartConfig = chartConfig
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
            self.definition = definition
            self.invalid = invalid
            self.revision = revision
        }
    }
}

extension Langfuse.UnstableDashboardWidget.View {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "observations": .observations
            case "scores-numeric": .scoresNumeric
            case "scores-boolean": .scoresBoolean
            case "scores-categorical": .scoresCategorical
            case "billable-units": .billableUnits
            case "traces": .traces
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
        case .traces: "traces"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardWidget.ChartType {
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

extension Langfuse.UnstableDashboardWidget {
    public enum View: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case observations
        case scoresNumeric
        case scoresBoolean
        case scoresCategorical
        case billableUnits
        case traces
        case other(String)
    }
}

extension Langfuse.UnstableDashboardWidget {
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
