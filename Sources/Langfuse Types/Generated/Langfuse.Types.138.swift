public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("traceId")
        public var traceId: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var level: Langfuse.ExperimentItem.Level
        public var environment: String
        @Named("experimentId")
        public var experimentId: String
        @Named("experimentName")
        public var experimentName: String
        @Named("experimentItemId")
        public var experimentItemId: String
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("experimentDatasetId")
        public var experimentDatasetId: String?
        @Named("experimentItemVersion")
        public var experimentItemVersion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var input: JSON?
        public var output: JSON?
        @Named("expectedOutput")
        public var expectedOutput: JSON?
        public var metadata: JSON?
        @Named("experimentItemMetadata")
        public var experimentItemMetadata: JSON?
        @Named("experimentMetadata")
        public var experimentMetadata: JSON?
        @Named("experimentDescription")
        public var experimentDescription: String?
        public var scores: [Langfuse.ScoreV3]?

        public init(
            id: String,
            traceId: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            level: Langfuse.ExperimentItem.Level,
            environment: String,
            experimentId: String,
            experimentName: String,
            experimentItemId: String,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            experimentDatasetId: String? = nil,
            experimentItemVersion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            input: JSON? = nil,
            output: JSON? = nil,
            expectedOutput: JSON? = nil,
            metadata: JSON? = nil,
            experimentItemMetadata: JSON? = nil,
            experimentMetadata: JSON? = nil,
            experimentDescription: String? = nil,
            scores: [Langfuse.ScoreV3]? = nil
        ) {
            self.id = id
            self.traceId = traceId
            self.startTime = startTime
            self.level = level
            self.environment = environment
            self.experimentId = experimentId
            self.experimentName = experimentName
            self.experimentItemId = experimentItemId
            self.endTime = endTime
            self.experimentDatasetId = experimentDatasetId
            self.experimentItemVersion = experimentItemVersion
            self.input = input
            self.output = output
            self.expectedOutput = expectedOutput
            self.metadata = metadata
            self.experimentItemMetadata = experimentItemMetadata
            self.experimentMetadata = experimentMetadata
            self.experimentDescription = experimentDescription
            self.scores = scores
        }
    }
}

extension Langfuse.ExperimentItem.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBUG": .debug
            case "DEFAULT": .`default`
            case "WARNING": .warning
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debug: "DEBUG"
        case .`default`: "DEFAULT"
        case .warning: "WARNING"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Langfuse.ExperimentItem {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case `default`
        case warning
        case error
        case other(String)
    }
}
