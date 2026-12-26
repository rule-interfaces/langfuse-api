public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetLabelOption: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?

        public init(value: String, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}
