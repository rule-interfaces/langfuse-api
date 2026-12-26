public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetClustering: Hashable, Sendable, JSON.Coded {
        public var mode: Langfuse.UnstableTopicFacetClustering.Mode

        public init(mode: Langfuse.UnstableTopicFacetClustering.Mode) {
            self.mode = mode
        }
    }
}

extension Langfuse.UnstableTopicFacetClustering.Mode {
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

extension Langfuse.UnstableTopicFacetClustering {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case perLabel
        case other(String)
    }
}
