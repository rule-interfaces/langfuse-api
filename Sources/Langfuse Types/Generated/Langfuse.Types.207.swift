import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelSpan: Hashable, Sendable, JSON.Coded {
        @Named("traceId")
        public var traceId: JSON?
        @Named("spanId")
        public var spanId: JSON?
        @Named("parentSpanId")
        public var parentSpanId: JSON?
        public var name: String?
        public var kind: Int64?
        @Named("startTimeUnixNano")
        public var startTimeUnixNano: JSON?
        @Named("endTimeUnixNano")
        public var endTimeUnixNano: JSON?
        public var attributes: [Langfuse.OtelAttribute]?
        public var status: JSON?

        public init(
            traceId: JSON? = nil,
            spanId: JSON? = nil,
            parentSpanId: JSON? = nil,
            name: String? = nil,
            kind: Int64? = nil,
            startTimeUnixNano: JSON? = nil,
            endTimeUnixNano: JSON? = nil,
            attributes: [Langfuse.OtelAttribute]? = nil,
            status: JSON? = nil
        ) {
            self.traceId = traceId
            self.spanId = spanId
            self.parentSpanId = parentSpanId
            self.name = name
            self.kind = kind
            self.startTimeUnixNano = startTimeUnixNano
            self.endTimeUnixNano = endTimeUnixNano
            self.attributes = attributes
            self.status = status
        }
    }
}
