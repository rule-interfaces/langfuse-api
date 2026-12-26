public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetMetric: Hashable, Sendable, JSON.Coded {
        public var measure: String
        public var agg: Langfuse.UnstableDashboardWidgetMetric.Agg

        public init(measure: String, agg: Langfuse.UnstableDashboardWidgetMetric.Agg) {
            self.measure = measure
            self.agg = agg
        }
    }
}

extension Langfuse.UnstableDashboardWidgetMetric.Agg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "avg": .avg
            case "count": .count
            case "max": .max
            case "min": .min
            case "p50": .p50
            case "p75": .p75
            case "p90": .p90
            case "p95": .p95
            case "p99": .p99
            case "histogram": .histogram
            case "uniq": .uniq
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .avg: "avg"
        case .count: "count"
        case .max: "max"
        case .min: "min"
        case .p50: "p50"
        case .p75: "p75"
        case .p90: "p90"
        case .p95: "p95"
        case .p99: "p99"
        case .histogram: "histogram"
        case .uniq: "uniq"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardWidgetMetric {
    public enum Agg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case count
        case max
        case min
        case p50
        case p75
        case p90
        case p95
        case p99
        case histogram
        case uniq
        case other(String)
    }
}
