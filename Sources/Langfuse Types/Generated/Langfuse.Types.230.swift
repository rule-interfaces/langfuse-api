public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMultiQueryTabMetric: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var measure: String
        public var aggregation: Langfuse.UnstableDashboardMultiQueryTabMetric.Aggregation
        public var hidden: Bool?
        public var label: String?

        public init(id: String, measure: String, aggregation: Langfuse.UnstableDashboardMultiQueryTabMetric.Aggregation, hidden: Bool? = nil, label: String? = nil) {
            self.id = id
            self.measure = measure
            self.aggregation = aggregation
            self.hidden = hidden
            self.label = label
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryTabMetric.Aggregation {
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

extension Langfuse.UnstableDashboardMultiQueryTabMetric {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
