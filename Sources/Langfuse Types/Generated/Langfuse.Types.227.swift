import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMultiQueryTabSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var view: Langfuse.UnstableDashboardMultiQueryTabSource.View
        public var metrics: [Langfuse.UnstableDashboardMultiQueryTabMetric]
        public var dimensions: [Langfuse.UnstableDashboardWidgetDimension]
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]
        @Named("orderBy")
        public var orderBy: [Langfuse.UnstableDashboardMultiQueryOrder]?
        public var hidden: Bool?

        public init(
            id: String,
            label: String,
            view: Langfuse.UnstableDashboardMultiQueryTabSource.View,
            metrics: [Langfuse.UnstableDashboardMultiQueryTabMetric],
            dimensions: [Langfuse.UnstableDashboardWidgetDimension],
            filters: [Langfuse.UnstableDashboardWidgetFilter],
            orderBy: [Langfuse.UnstableDashboardMultiQueryOrder]? = nil,
            hidden: Bool? = nil
        ) {
            self.id = id
            self.label = label
            self.view = view
            self.metrics = metrics
            self.dimensions = dimensions
            self.filters = filters
            self.orderBy = orderBy
            self.hidden = hidden
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryTabSource.View {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "observations": .observations
            case "traces": .traces
            case "scores": .scores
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
        case .traces: "traces"
        case .scores: "scores"
        case .scoresNumeric: "scores-numeric"
        case .scoresBoolean: "scores-boolean"
        case .scoresCategorical: "scores-categorical"
        case .billableUnits: "billable-units"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryTabSource {
    public enum View: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case observations
        case traces
        case scores
        case scoresNumeric
        case scoresBoolean
        case scoresCategorical
        case billableUnits
        case other(String)
    }
}
