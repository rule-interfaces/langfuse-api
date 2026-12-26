import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelAttributeValue: Hashable, Sendable, JSON.Coded {
        @Named("stringValue")
        public var stringValue: String?
        @Named("intValue")
        public var intValue: Int64?
        @Named("doubleValue")
        public var doubleValue: Double?
        @Named("boolValue")
        public var boolValue: Bool?

        public init(stringValue: String? = nil, intValue: Int64? = nil, doubleValue: Double? = nil, boolValue: Bool? = nil) {
            self.stringValue = stringValue
            self.intValue = intValue
            self.doubleValue = doubleValue
            self.boolValue = boolValue
        }
    }
}
