import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(queueId: String, _ query: LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedAnnotationQueueItems
            func create(queueId: String, _ request: LangfuseContracts.API.AnnotationQueues.Items.Request.Create) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueueItem
            func get(queueId: String, itemId: String) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueueItem
            func update(queueId: String, itemId: String, _ request: LangfuseContracts.API.AnnotationQueues.Items.Request.Update) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueueItem
            func delete(queueId: String, itemId: String) async throws(Langfuse.Failure) -> Langfuse.DeleteAnnotationQueueItemResponse
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items: HTTP.Interface {}

extension LangfuseContracts.API.AnnotationQueues.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/annotation-queues"
        \.queueId
        "items"
        HTTP.Query.form(LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/annotation-queues"
        \.queueId
        "items"
        HTTP.Body.json(LangfuseContracts.API.AnnotationQueues.Items.Request.Create.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/annotation-queues"
        \.queueId
        "items"
        \.itemId
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/annotation-queues"
        \.queueId
        "items"
        \.itemId
        HTTP.Body.json(LangfuseContracts.API.AnnotationQueues.Items.Request.Update.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/annotation-queues"
        \.queueId
        "items"
        \.itemId
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items {
    public enum Request {}
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery.Status?
        public var page: Int64?
        public var limit: Int64?

        public init(status: LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery.Status? = nil, page: Int64? = nil, limit: Int64? = nil) {
            self.status = status
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("objectId")
        public var objectId: String
        @Named("objectType")
        public var objectType: LangfuseContracts.API.AnnotationQueues.Items.Request.Create.ObjectType
        public var status: LangfuseContracts.API.AnnotationQueues.Items.Request.Create.Status?

        public init(
            objectId: String,
            objectType: LangfuseContracts.API.AnnotationQueues.Items.Request.Create.ObjectType,
            status: LangfuseContracts.API.AnnotationQueues.Items.Request.Create.Status? = nil
        ) {
            self.objectId = objectId
            self.objectType = objectType
            self.status = status
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: LangfuseContracts.API.AnnotationQueues.Items.Request.Update.Status?

        public init(status: LangfuseContracts.API.AnnotationQueues.Items.Request.Update.Status? = nil) {
            self.status = status
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case completed = "COMPLETED"
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request.Create.ObjectType {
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

extension LangfuseContracts.API.AnnotationQueues.Items.Request.Create.Status {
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

extension LangfuseContracts.API.AnnotationQueues.Items.Request.Create {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case observation
        case session
        case other(String)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case other(String)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Items.Request.Update.Status {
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

extension LangfuseContracts.API.AnnotationQueues.Items.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case other(String)
    }
}
