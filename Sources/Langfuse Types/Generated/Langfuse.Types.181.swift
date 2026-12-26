import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetLabelsInput: Hashable, Sendable, JSON.Coded {
        public var options: [Langfuse.UnstableTopicFacetLabelOption]
        public var description: String?
        @Named("shouldAllowMultipleMatches")
        public var shouldAllowMultipleMatches: Bool?

        public init(options: [Langfuse.UnstableTopicFacetLabelOption], description: String? = nil, shouldAllowMultipleMatches: Bool? = nil) {
            self.options = options
            self.description = description
            self.shouldAllowMultipleMatches = shouldAllowMultipleMatches
        }
    }
}
