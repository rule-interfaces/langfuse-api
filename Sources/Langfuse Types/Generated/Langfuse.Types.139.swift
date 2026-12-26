public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelPrice: Hashable, Sendable, JSON.Coded {
        public var price: Double

        public init(price: Double) {
            self.price = price
        }
    }
}
