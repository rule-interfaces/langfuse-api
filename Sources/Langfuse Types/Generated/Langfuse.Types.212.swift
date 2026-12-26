import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableMultiQueryWidget: Hashable, Sendable, JSON.Coded {
        @Named("schemaVersion")
        public var schemaVersion: Int64
        public let kind: Langfuse.UnstableMultiQueryWidget.Kind
        public var config: Langfuse.UnstableDashboardMultiQueryConfig

        public init(schemaVersion: Int64, config: Langfuse.UnstableDashboardMultiQueryConfig) {
            self.schemaVersion = schemaVersion
            self.config = config
            self.kind = .multiQuery
        }

        private init(schemaVersion: Int64, kind: Langfuse.UnstableMultiQueryWidget.Kind, config: Langfuse.UnstableDashboardMultiQueryConfig) {
            self.schemaVersion = schemaVersion
            self.kind = kind
            self.config = config
        }
    }
}

extension Langfuse.UnstableMultiQueryWidget.Kind {
    public var description: String { rawValue }
}

extension Langfuse.UnstableMultiQueryWidget {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiQuery
    }
}
