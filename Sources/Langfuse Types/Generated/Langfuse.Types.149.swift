public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimFeatureSupport: Hashable, Sendable, JSON.Coded {
        public var supported: Bool

        public init(supported: Bool) {
            self.supported = supported
        }
    }
}
