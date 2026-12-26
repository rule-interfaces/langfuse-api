public import JSON

extension Langfuse {
    public enum PricingTierCondition: Hashable, Sendable, JSON.Coded {
        indirect case pricingTierUsageCondition(Langfuse.PricingTierUsageCondition)
        indirect case pricingTierAttributeCondition(Langfuse.PricingTierAttributeCondition)
        case other(JSON)
    }
}

extension Langfuse.PricingTierCondition {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operator"] == .string("in") { return .pricingTierAttributeCondition(try Langfuse.PricingTierAttributeCondition.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["usageDetailPattern", "operator", "value", "caseSensitive"]) {
                    return .pricingTierUsageCondition(try Langfuse.PricingTierUsageCondition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pricingTierUsageCondition(let value): try Langfuse.PricingTierUsageCondition.coder.json(value)
                case .pricingTierAttributeCondition(let value): try Langfuse.PricingTierAttributeCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
