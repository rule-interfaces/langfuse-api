public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicSnapshotSummarize: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var selection: Langfuse.UnstableTopicSnapshotSummarize.Selection

        public init(limit: Int64, selection: Langfuse.UnstableTopicSnapshotSummarize.Selection) {
            self.limit = limit
            self.selection = selection
        }
    }
}

extension Langfuse.UnstableTopicSnapshotSummarize.Selection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "random": .random
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "random"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicSnapshotSummarize {
    public enum Selection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case latest
        case other(String)
    }
}
