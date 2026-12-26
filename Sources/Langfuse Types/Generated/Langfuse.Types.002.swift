public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationQueueItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("queueId")
        public var queueId: String
        @Named("objectId")
        public var objectId: String
        @Named("objectType")
        public var objectType: Langfuse.AnnotationQueueItem.ObjectType
        public var status: Langfuse.AnnotationQueueItem.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            queueId: String,
            objectId: String,
            objectType: Langfuse.AnnotationQueueItem.ObjectType,
            status: Langfuse.AnnotationQueueItem.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.queueId = queueId
            self.objectId = objectId
            self.objectType = objectType
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.completedAt = completedAt
        }
    }
}

extension Langfuse.AnnotationQueueItem.ObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRACE": .trace
            case "OBSERVATION": .observation
            case "SESSION": .session
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "TRACE"
        case .observation: "OBSERVATION"
        case .session: "SESSION"
        case .other(let value): value
        }
    }
}

extension Langfuse.AnnotationQueueItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Langfuse.AnnotationQueueItem {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case observation
        case session
        case other(String)
    }
}

extension Langfuse.AnnotationQueueItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case other(String)
    }
}
