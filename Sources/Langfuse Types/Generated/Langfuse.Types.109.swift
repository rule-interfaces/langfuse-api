import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingTier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("isDefault")
        public var isDefault: Bool
        public var priority: Int64
        public var conditions: [Langfuse.PricingTierCondition]
        public var prices: [String: Double]

        public init(id: String, name: String, isDefault: Bool, priority: Int64, conditions: [Langfuse.PricingTierCondition], prices: [String: Double]) {
            self.id = id
            self.name = name
            self.isDefault = isDefault
            self.priority = priority
            self.conditions = conditions
            self.prices = prices
        }
    }
}
