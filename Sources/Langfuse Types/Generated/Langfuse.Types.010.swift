import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingTierInput: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var priority: Int64
        public var conditions: [Langfuse.PricingTierConditionInput]
        public var prices: [String: Double]
        @Named("isDefault")
        public var isDefault: Bool?

        public init(name: String, priority: Int64, conditions: [Langfuse.PricingTierConditionInput], prices: [String: Double], isDefault: Bool? = nil) {
            self.name = name
            self.priority = priority
            self.conditions = conditions
            self.prices = prices
            self.isDefault = isDefault
        }
    }
}
