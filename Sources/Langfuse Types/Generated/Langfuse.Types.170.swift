public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetChartThreshold: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var `operator`: Langfuse.UnstableDashboardWidgetChartThreshold.Operator
        public var color: String
        public var label: String?

        public init(value: Double, operator: Langfuse.UnstableDashboardWidgetChartThreshold.Operator, color: String, label: String? = nil) {
            self.value = value
            self.`operator` = `operator`
            self.color = color
            self.label = label
        }
    }
}

extension Langfuse.UnstableDashboardWidgetChartThreshold.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GT": .gt
            case "GTE": .gte
            case "LT": .lt
            case "LTE": .lte
            case "EQ": .eq
            case "NEQ": .neq
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gt: "GT"
        case .gte: "GTE"
        case .lt: "LT"
        case .lte: "LTE"
        case .eq: "EQ"
        case .neq: "NEQ"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardWidgetChartThreshold {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gt
        case gte
        case lt
        case lte
        case eq
        case neq
        case other(String)
    }
}
