public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    public enum ScoreV3: Hashable, Sendable, JSON.Coded {
        indirect case numericScoreV3(Langfuse.ScoreV3.NumericScoreV3)
        indirect case booleanScoreV3(Langfuse.ScoreV3.BooleanScoreV3)
        indirect case categoricalScoreV3(Langfuse.ScoreV3.CategoricalScoreV3)
        indirect case textScoreV3(Langfuse.ScoreV3.TextScoreV3)
        indirect case correctionScoreV3(Langfuse.ScoreV3.CorrectionScoreV3)
        case other(JSON)
    }
}

extension Langfuse.ScoreV3.NumericScoreV3.DataType {
    public var description: String { rawValue }
}

extension Langfuse.ScoreV3.NumericScoreV3.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNOTATION": .annotation
            case "API": .api
            case "EVAL": .eval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annotation: "ANNOTATION"
        case .api: "API"
        case .eval: "EVAL"
        case .other(let value): value
        }
    }
}

extension Langfuse.ScoreV3.NumericScoreV3 {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numeric = "NUMERIC"
    }
}

extension Langfuse.ScoreV3.NumericScoreV3 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annotation
        case api
        case eval
        case other(String)
    }
}

extension Langfuse.ScoreV3.BooleanScoreV3.DataType {
    public var description: String { rawValue }
}

extension Langfuse.ScoreV3.BooleanScoreV3.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNOTATION": .annotation
            case "API": .api
            case "EVAL": .eval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annotation: "ANNOTATION"
        case .api: "API"
        case .eval: "EVAL"
        case .other(let value): value
        }
    }
}

extension Langfuse.ScoreV3.BooleanScoreV3 {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean = "BOOLEAN"
    }
}

extension Langfuse.ScoreV3.BooleanScoreV3 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annotation
        case api
        case eval
        case other(String)
    }
}

extension Langfuse.ScoreV3.CategoricalScoreV3.DataType {
    public var description: String { rawValue }
}

extension Langfuse.ScoreV3.CategoricalScoreV3.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNOTATION": .annotation
            case "API": .api
            case "EVAL": .eval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annotation: "ANNOTATION"
        case .api: "API"
        case .eval: "EVAL"
        case .other(let value): value
        }
    }
}

extension Langfuse.ScoreV3.CategoricalScoreV3 {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categorical = "CATEGORICAL"
    }
}

extension Langfuse.ScoreV3.CategoricalScoreV3 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annotation
        case api
        case eval
        case other(String)
    }
}

extension Langfuse.ScoreV3.TextScoreV3.DataType {
    public var description: String { rawValue }
}

extension Langfuse.ScoreV3.TextScoreV3.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNOTATION": .annotation
            case "API": .api
            case "EVAL": .eval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annotation: "ANNOTATION"
        case .api: "API"
        case .eval: "EVAL"
        case .other(let value): value
        }
    }
}

extension Langfuse.ScoreV3.TextScoreV3 {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text = "TEXT"
    }
}

extension Langfuse.ScoreV3.TextScoreV3 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annotation
        case api
        case eval
        case other(String)
    }
}

extension Langfuse.ScoreV3.CorrectionScoreV3.DataType {
    public var description: String { rawValue }
}

extension Langfuse.ScoreV3.CorrectionScoreV3.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANNOTATION": .annotation
            case "API": .api
            case "EVAL": .eval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annotation: "ANNOTATION"
        case .api: "API"
        case .eval: "EVAL"
        case .other(let value): value
        }
    }
}

extension Langfuse.ScoreV3.CorrectionScoreV3 {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case correction = "CORRECTION"
    }
}

extension Langfuse.ScoreV3.CorrectionScoreV3 {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annotation
        case api
        case eval
        case other(String)
    }
}

extension Langfuse.ScoreV3 {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["dataType"] == .string("NUMERIC") { return .numericScoreV3(try Langfuse.ScoreV3.NumericScoreV3.coder.parse(json: json)) }
                if json.isObject && json["dataType"] == .string("BOOLEAN") { return .booleanScoreV3(try Langfuse.ScoreV3.BooleanScoreV3.coder.parse(json: json)) }
                if json.isObject && json["dataType"] == .string("CATEGORICAL") { return .categoricalScoreV3(try Langfuse.ScoreV3.CategoricalScoreV3.coder.parse(json: json)) }
                if json.isObject && json["dataType"] == .string("TEXT") { return .textScoreV3(try Langfuse.ScoreV3.TextScoreV3.coder.parse(json: json)) }
                if json.isObject && json["dataType"] == .string("CORRECTION") { return .correctionScoreV3(try Langfuse.ScoreV3.CorrectionScoreV3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numericScoreV3(let value): try Langfuse.ScoreV3.NumericScoreV3.coder.json(value)
                case .booleanScoreV3(let value): try Langfuse.ScoreV3.BooleanScoreV3.coder.json(value)
                case .categoricalScoreV3(let value): try Langfuse.ScoreV3.CategoricalScoreV3.coder.json(value)
                case .textScoreV3(let value): try Langfuse.ScoreV3.TextScoreV3.coder.json(value)
                case .correctionScoreV3(let value): try Langfuse.ScoreV3.CorrectionScoreV3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.ScoreV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumericScoreV3: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.ScoreV3.NumericScoreV3.DataType
        public var value: Double
        public var id: String
        @Named("projectId")
        public var projectId: String
        public var name: String
        public var source: Langfuse.ScoreV3.NumericScoreV3.Source
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        @Named("configId")
        public var configId: String?
        public var metadata: JSON?
        @Named("authorUserId")
        public var authorUserId: String?
        @Named("queueId")
        public var queueId: String?
        public var subject: Langfuse.ScoreSubjectV3?

        public init(
            value: Double,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.NumericScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            configId: String? = nil,
            metadata: JSON? = nil,
            authorUserId: String? = nil,
            queueId: String? = nil,
            subject: Langfuse.ScoreSubjectV3? = nil
        ) {
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
            self.dataType = .numeric
        }

        private init(
            dataType: Langfuse.ScoreV3.NumericScoreV3.DataType,
            value: Double,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.NumericScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            configId: String?,
            metadata: JSON?,
            authorUserId: String?,
            queueId: String?,
            subject: Langfuse.ScoreSubjectV3?
        ) {
            self.dataType = dataType
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
        }
    }
}

extension Langfuse.ScoreV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanScoreV3: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.ScoreV3.BooleanScoreV3.DataType
        public var value: Bool
        public var id: String
        @Named("projectId")
        public var projectId: String
        public var name: String
        public var source: Langfuse.ScoreV3.BooleanScoreV3.Source
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        @Named("configId")
        public var configId: String?
        public var metadata: JSON?
        @Named("authorUserId")
        public var authorUserId: String?
        @Named("queueId")
        public var queueId: String?
        public var subject: Langfuse.ScoreSubjectV3?

        public init(
            value: Bool,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.BooleanScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            configId: String? = nil,
            metadata: JSON? = nil,
            authorUserId: String? = nil,
            queueId: String? = nil,
            subject: Langfuse.ScoreSubjectV3? = nil
        ) {
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
            self.dataType = .boolean
        }

        private init(
            dataType: Langfuse.ScoreV3.BooleanScoreV3.DataType,
            value: Bool,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.BooleanScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            configId: String?,
            metadata: JSON?,
            authorUserId: String?,
            queueId: String?,
            subject: Langfuse.ScoreSubjectV3?
        ) {
            self.dataType = dataType
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
        }
    }
}

extension Langfuse.ScoreV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoricalScoreV3: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.ScoreV3.CategoricalScoreV3.DataType
        public var value: String
        public var id: String
        @Named("projectId")
        public var projectId: String
        public var name: String
        public var source: Langfuse.ScoreV3.CategoricalScoreV3.Source
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        @Named("configId")
        public var configId: String?
        public var metadata: JSON?
        @Named("authorUserId")
        public var authorUserId: String?
        @Named("queueId")
        public var queueId: String?
        public var subject: Langfuse.ScoreSubjectV3?

        public init(
            value: String,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.CategoricalScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            configId: String? = nil,
            metadata: JSON? = nil,
            authorUserId: String? = nil,
            queueId: String? = nil,
            subject: Langfuse.ScoreSubjectV3? = nil
        ) {
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
            self.dataType = .categorical
        }

        private init(
            dataType: Langfuse.ScoreV3.CategoricalScoreV3.DataType,
            value: String,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.CategoricalScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            configId: String?,
            metadata: JSON?,
            authorUserId: String?,
            queueId: String?,
            subject: Langfuse.ScoreSubjectV3?
        ) {
            self.dataType = dataType
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
        }
    }
}

extension Langfuse.ScoreV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextScoreV3: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.ScoreV3.TextScoreV3.DataType
        public var value: String
        public var id: String
        @Named("projectId")
        public var projectId: String
        public var name: String
        public var source: Langfuse.ScoreV3.TextScoreV3.Source
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        @Named("configId")
        public var configId: String?
        public var metadata: JSON?
        @Named("authorUserId")
        public var authorUserId: String?
        @Named("queueId")
        public var queueId: String?
        public var subject: Langfuse.ScoreSubjectV3?

        public init(
            value: String,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.TextScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            configId: String? = nil,
            metadata: JSON? = nil,
            authorUserId: String? = nil,
            queueId: String? = nil,
            subject: Langfuse.ScoreSubjectV3? = nil
        ) {
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
            self.dataType = .text
        }

        private init(
            dataType: Langfuse.ScoreV3.TextScoreV3.DataType,
            value: String,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.TextScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            configId: String?,
            metadata: JSON?,
            authorUserId: String?,
            queueId: String?,
            subject: Langfuse.ScoreSubjectV3?
        ) {
            self.dataType = dataType
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
        }
    }
}

extension Langfuse.ScoreV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CorrectionScoreV3: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.ScoreV3.CorrectionScoreV3.DataType
        public var value: String
        public var id: String
        @Named("projectId")
        public var projectId: String
        public var name: String
        public var source: Langfuse.ScoreV3.CorrectionScoreV3.Source
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        @Named("configId")
        public var configId: String?
        public var metadata: JSON?
        @Named("authorUserId")
        public var authorUserId: String?
        @Named("queueId")
        public var queueId: String?
        public var subject: Langfuse.ScoreSubjectV3?

        public init(
            value: String,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.CorrectionScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            configId: String? = nil,
            metadata: JSON? = nil,
            authorUserId: String? = nil,
            queueId: String? = nil,
            subject: Langfuse.ScoreSubjectV3? = nil
        ) {
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
            self.dataType = .correction
        }

        private init(
            dataType: Langfuse.ScoreV3.CorrectionScoreV3.DataType,
            value: String,
            id: String,
            projectId: String,
            name: String,
            source: Langfuse.ScoreV3.CorrectionScoreV3.Source,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            configId: String?,
            metadata: JSON?,
            authorUserId: String?,
            queueId: String?,
            subject: Langfuse.ScoreSubjectV3?
        ) {
            self.dataType = dataType
            self.value = value
            self.id = id
            self.projectId = projectId
            self.name = name
            self.source = source
            self.timestamp = timestamp
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.comment = comment
            self.configId = configId
            self.metadata = metadata
            self.authorUserId = authorUserId
            self.queueId = queueId
            self.subject = subject
        }
    }
}
