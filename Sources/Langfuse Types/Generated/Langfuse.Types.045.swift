import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelResourceSpan: Hashable, Sendable, JSON.Coded {
        public var resource: Langfuse.OtelResource?
        @Named("scopeSpans")
        public var scopeSpans: [Langfuse.OtelScopeSpan]?

        public init(resource: Langfuse.OtelResource? = nil, scopeSpans: [Langfuse.OtelScopeSpan]? = nil) {
            self.resource = resource
            self.scopeSpans = scopeSpans
        }
    }
}
