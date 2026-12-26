public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptMetaV3: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Langfuse.PromptMetaV3.TypeValue
        public var tags: [String]
        @Named("latestVersion")
        public var latestVersion: Int64
        @Named("latestVersionCreatedAt")
        public var latestVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("productionVersion")
        public var productionVersion: Int64?
        @Named("productionVersionCreatedAt")
        public var productionVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            type: Langfuse.PromptMetaV3.TypeValue,
            tags: [String],
            latestVersion: Int64,
            latestVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            productionVersion: Int64? = nil,
            productionVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.type = type
            self.tags = tags
            self.latestVersion = latestVersion
            self.latestVersionCreatedAt = latestVersionCreatedAt
            self.productionVersion = productionVersion
            self.productionVersionCreatedAt = productionVersionCreatedAt
        }
    }
}

extension Langfuse.PromptMetaV3.TypeValue {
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

extension Langfuse.PromptMetaV3 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chat
        case text
        case other(String)
    }
}
