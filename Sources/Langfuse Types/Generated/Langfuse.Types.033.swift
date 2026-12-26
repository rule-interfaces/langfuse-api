public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedEvaluator: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]

        public init(data: [JSON]) {
            self.data = data
        }
    }
}
