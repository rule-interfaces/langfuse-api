public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Langfuse.DatasetItem.Status
        public var input: JSON
        @Named("expectedOutput")
        public var expectedOutput: JSON
        public var metadata: JSON
        @Named("datasetId")
        public var datasetId: String
        @Named("datasetName")
        public var datasetName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("mediaReferences")
        public var mediaReferences: [Langfuse.DatasetItemMediaReference]
        @Named("sourceTraceId")
        public var sourceTraceId: String?
        @Named("sourceObservationId")
        public var sourceObservationId: String?
        public var version: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            status: Langfuse.DatasetItem.Status,
            input: JSON,
            expectedOutput: JSON,
            metadata: JSON,
            datasetId: String,
            datasetName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            mediaReferences: [Langfuse.DatasetItemMediaReference],
            sourceTraceId: String? = nil,
            sourceObservationId: String? = nil,
            version: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.input = input
            self.expectedOutput = expectedOutput
            self.metadata = metadata
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.mediaReferences = mediaReferences
            self.sourceTraceId = sourceTraceId
            self.sourceObservationId = sourceObservationId
            self.version = version
        }
    }
}

extension Langfuse.DatasetItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Langfuse.DatasetItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
