import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkConfig: Hashable, Sendable, JSON.Coded {
        public var supported: Bool
        @Named("maxOperations")
        public var maxOperations: Int64
        @Named("maxPayloadSize")
        public var maxPayloadSize: Int64

        public init(supported: Bool, maxOperations: Int64, maxPayloadSize: Int64) {
            self.supported = supported
            self.maxOperations = maxOperations
            self.maxPayloadSize = maxPayloadSize
        }
    }
}
