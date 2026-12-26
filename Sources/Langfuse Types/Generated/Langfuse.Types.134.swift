public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptMeta: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Langfuse.PromptMeta.TypeValue
        public var versions: [Int64]
        public var labels: [String]
        public var tags: [String]
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastConfig")
        public var lastConfig: JSON

        public init(
            name: String,
            type: Langfuse.PromptMeta.TypeValue,
            versions: [Int64],
            labels: [String],
            tags: [String],
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastConfig: JSON
        ) {
            self.name = name
            self.type = type
            self.versions = versions
            self.labels = labels
            self.tags = tags
            self.lastUpdatedAt = lastUpdatedAt
            self.lastConfig = lastConfig
        }
    }
}

extension Langfuse.PromptMeta.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chat": .chat
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chat: "chat"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Langfuse.PromptMeta {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chat
        case text
        case other(String)
    }
}
