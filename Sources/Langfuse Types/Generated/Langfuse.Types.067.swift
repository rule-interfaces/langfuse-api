public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScoreRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: Langfuse.CreateScoreValue
        public var id: String?
        @Named("traceId")
        public var traceId: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("observationId")
        public var observationId: String?
        @Named("datasetRunId")
        public var datasetRunId: String?
        public var comment: String?
        public var metadata: JSON?
        public var environment: String?
        @Named("queueId")
        public var queueId: String?
        @Named("dataType")
        public var dataType: Langfuse.CreateScoreRequest.DataType?
        @Named("configId")
        public var configId: String?
        public var source: Langfuse.CreateScoreRequest.Source?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            value: Langfuse.CreateScoreValue,
            id: String? = nil,
            traceId: String? = nil,
            sessionId: String? = nil,
            observationId: String? = nil,
            datasetRunId: String? = nil,
            comment: String? = nil,
            metadata: JSON? = nil,
            environment: String? = nil,
            queueId: String? = nil,
            dataType: Langfuse.CreateScoreRequest.DataType? = nil,
            configId: String? = nil,
            source: Langfuse.CreateScoreRequest.Source? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.value = value
            self.id = id
            self.traceId = traceId
            self.sessionId = sessionId
            self.observationId = observationId
            self.datasetRunId = datasetRunId
            self.comment = comment
            self.metadata = metadata
            self.environment = environment
            self.queueId = queueId
            self.dataType = dataType
            self.configId = configId
            self.source = source
            self.timestamp = timestamp
        }
    }
}

extension Langfuse.CreateScoreRequest.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NUMERIC": .numeric
            case "BOOLEAN": .boolean
            case "CATEGORICAL": .categorical
            case "CORRECTION": .correction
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
        case .correction: "CORRECTION"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension Langfuse.CreateScoreRequest.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API": .api
            case "ANNOTATION": .annotation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "API"
        case .annotation: "ANNOTATION"
        case .other(let value): value
        }
    }
}

extension Langfuse.CreateScoreRequest {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numeric
        case boolean
        case categorical
        case correction
        case text
        case other(String)
    }
}

extension Langfuse.CreateScoreRequest {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case annotation
        case other(String)
    }
}
