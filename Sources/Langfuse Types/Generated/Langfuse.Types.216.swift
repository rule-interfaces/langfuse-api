import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetLabels: Hashable, Sendable, JSON.Coded {
        public var options: [Langfuse.UnstableTopicFacetLabelOption]
        @Named("shouldAllowMultipleMatches")
        public let shouldAllowMultipleMatches: Langfuse.UnstableTopicFacetLabels.ShouldAllowMultipleMatches
        public var description: String?

        public init(options: [Langfuse.UnstableTopicFacetLabelOption], description: String? = nil) {
            self.options = options
            self.description = description
            self.shouldAllowMultipleMatches = .`false`
        }

        private init(options: [Langfuse.UnstableTopicFacetLabelOption], shouldAllowMultipleMatches: Langfuse.UnstableTopicFacetLabels.ShouldAllowMultipleMatches, description: String?) {
            self.options = options
            self.shouldAllowMultipleMatches = shouldAllowMultipleMatches
            self.description = description
        }
    }
}

extension Langfuse.UnstableTopicFacetLabels.ShouldAllowMultipleMatches {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Langfuse.UnstableTopicFacetLabels {
    public enum ShouldAllowMultipleMatches: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
