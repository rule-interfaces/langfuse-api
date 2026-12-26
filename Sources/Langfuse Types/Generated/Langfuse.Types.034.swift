public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservationsV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.ObservationV2]
        public var meta: Langfuse.ObservationsV2Meta

        public init(data: [Langfuse.ObservationV2], meta: Langfuse.ObservationsV2Meta) {
            self.data = data
            self.meta = meta
        }
    }
}
