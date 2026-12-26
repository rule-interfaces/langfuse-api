import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableMarkdownWidget: Hashable, Sendable, JSON.Coded {
        @Named("schemaVersion")
        public var schemaVersion: Int64
        public let kind: Langfuse.UnstableMarkdownWidget.Kind
        public var config: Langfuse.UnstableDashboardMarkdownConfig

        public init(schemaVersion: Int64, config: Langfuse.UnstableDashboardMarkdownConfig) {
            self.schemaVersion = schemaVersion
            self.config = config
            self.kind = .markdown
        }

        private init(schemaVersion: Int64, kind: Langfuse.UnstableMarkdownWidget.Kind, config: Langfuse.UnstableDashboardMarkdownConfig) {
            self.schemaVersion = schemaVersion
            self.kind = kind
            self.config = config
        }
    }
}

extension Langfuse.UnstableMarkdownWidget.Kind {
    public var description: String { rawValue }
}

extension Langfuse.UnstableMarkdownWidget {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}
