import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupMember: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("$ref")
        public var ref: String
        public var type: String
        public var display: String?

        public init(value: String, ref: String, type: String, display: String? = nil) {
            self.value = value
            self.ref = ref
            self.type = type
            self.display = display
        }
    }
}
