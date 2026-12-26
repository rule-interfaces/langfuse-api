public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingTierAttributeCondition: Hashable, Sendable, JSON.Coded {
        public var source: Langfuse.PricingTierAttributeCondition.Source
        public var key: String
        public let `operator`: Langfuse.PricingTierAttributeCondition.Operator
        public var values: [String]

        public init(source: Langfuse.PricingTierAttributeCondition.Source, key: String, values: [String]) {
            self.source = source
            self.key = key
            self.values = values
            self.`operator` = .`in`
        }

        private init(source: Langfuse.PricingTierAttributeCondition.Source, key: String, operator: Langfuse.PricingTierAttributeCondition.Operator, values: [String]) {
            self.source = source
            self.key = key
            self.`operator` = `operator`
            self.values = values
        }
    }
}

extension Langfuse.PricingTierAttributeCondition.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "model_parameters": .modelParameters
            case "metadata": .metadata
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modelParameters: "model_parameters"
        case .metadata: "metadata"
        case .other(let value): value
        }
    }
}

extension Langfuse.PricingTierAttributeCondition.Operator {
    public var description: String { rawValue }
}

extension Langfuse.PricingTierAttributeCondition {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modelParameters
        case metadata
        case other(String)
    }
}

extension Langfuse.PricingTierAttributeCondition {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `in`
    }
}
