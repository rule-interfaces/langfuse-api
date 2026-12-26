public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreConfig: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("projectId")
        public var projectId: String
        @Named("dataType")
        public var dataType: Langfuse.ScoreConfig.DataType
        @Named("isArchived")
        public var isArchived: Bool
        @Named("minValue")
        public var minValue: Double?
        @Named("maxValue")
        public var maxValue: Double?
        public var categories: [Langfuse.ConfigCategory]?
        public var description: String?

        public init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectId: String,
            dataType: Langfuse.ScoreConfig.DataType,
            isArchived: Bool,
            minValue: Double? = nil,
            maxValue: Double? = nil,
            categories: [Langfuse.ConfigCategory]? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.projectId = projectId
            self.dataType = dataType
            self.isArchived = isArchived
            self.minValue = minValue
            self.maxValue = maxValue
            self.categories = categories
            self.description = description
        }
    }
}

extension Langfuse.ScoreConfig.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NUMERIC": .numeric
            case "BOOLEAN": .boolean
            case "CATEGORICAL": .categorical
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .numeric: "NUMERIC"
        case .boolean: "BOOLEAN"
        case .categorical: "CATEGORICAL"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension Langfuse.ScoreConfig {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numeric
        case boolean
        case categorical
        case text
        case other(String)
    }
}
