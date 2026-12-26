public import JSON

extension Langfuse {
    public enum PricingTierConditionInput: Hashable, Sendable, JSON.Coded {
        indirect case pricingTierUsageConditionInput(Langfuse.PricingTierUsageConditionInput)
        indirect case pricingTierAttributeCondition(Langfuse.PricingTierAttributeCondition)
        case other(JSON)
    }
}

extension Langfuse.PricingTierConditionInput {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operator"] == .string("in") { return .pricingTierAttributeCondition(try Langfuse.PricingTierAttributeCondition.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["usageDetailPattern", "operator", "value"]) {
                    return .pricingTierUsageConditionInput(try Langfuse.PricingTierUsageConditionInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pricingTierUsageConditionInput(let value): try Langfuse.PricingTierUsageConditionInput.coder.json(value)
                case .pricingTierAttributeCondition(let value): try Langfuse.PricingTierAttributeCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
