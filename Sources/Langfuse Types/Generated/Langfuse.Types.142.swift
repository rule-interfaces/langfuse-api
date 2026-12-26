public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelScopeSpan: Hashable, Sendable, JSON.Coded {
        public var scope: Langfuse.OtelScope?
        public var spans: [Langfuse.OtelSpan]?

        public init(scope: Langfuse.OtelScope? = nil, spans: [Langfuse.OtelSpan]? = nil) {
            self.scope = scope
            self.spans = spans
        }
    }
}
