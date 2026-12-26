import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingTierUsageCondition: Hashable, Sendable, JSON.Coded {
        @Named("usageDetailPattern")
        public var usageDetailPattern: String
        public var `operator`: Langfuse.PricingTierUsageCondition.Operator
        public var value: Double
        @Named("caseSensitive")
        public var caseSensitive: Bool

        public init(usageDetailPattern: String, operator: Langfuse.PricingTierUsageCondition.Operator, value: Double, caseSensitive: Bool) {
            self.usageDetailPattern = usageDetailPattern
            self.`operator` = `operator`
            self.value = value
            self.caseSensitive = caseSensitive
        }
    }
}

extension Langfuse.PricingTierUsageCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            case "eq": .eq
            case "neq": .neq
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .eq: "eq"
        case .neq: "neq"
        case .other(let value): value
        }
    }
}

extension Langfuse.PricingTierUsageCondition {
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
