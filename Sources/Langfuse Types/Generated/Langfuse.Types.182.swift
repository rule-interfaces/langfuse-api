public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetClusteringInput: Hashable, Sendable, JSON.Coded {
        public var mode: Langfuse.UnstableTopicFacetClusteringInput.Mode?

        public init(mode: Langfuse.UnstableTopicFacetClusteringInput.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension Langfuse.UnstableTopicFacetClusteringInput.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "per_label": .perLabel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .perLabel: "per_label"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicFacetClusteringInput {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case perLabel
        case other(String)
    }
}
