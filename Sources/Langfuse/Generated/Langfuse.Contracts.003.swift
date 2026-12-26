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

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotationQueues: AnnotationQueues.Interface, Sendable {
        public protocol Interface {
            var items: LangfuseContracts.API.AnnotationQueues.Items { get }
            var assignments: LangfuseContracts.API.AnnotationQueues.Assignments { get }
            func list(_ query: LangfuseContracts.API.AnnotationQueues.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedAnnotationQueues
            func create(_ request: LangfuseContracts.API.AnnotationQueues.Request.Create) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueue
            func get(queueId: String) async throws(Langfuse.Failure) -> Langfuse.AnnotationQueue
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues: HTTP.Interface {}

extension LangfuseContracts.API.AnnotationQueues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/annotation-queues"
        HTTP.Query.form(LangfuseContracts.API.AnnotationQueues.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/annotation-queues"
        HTTP.Body.json(LangfuseContracts.API.AnnotationQueues.Request.Create.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/annotation-queues"
        \.queueId
    }
}

extension LangfuseContracts.API.AnnotationQueues {
    public enum Request {}
}

extension LangfuseContracts.API.AnnotationQueues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("scoreConfigIds")
        public var scoreConfigIds: [String]
        public var description: String?

        public init(name: String, scoreConfigIds: [String], description: String? = nil) {
            self.name = name
            self.scoreConfigIds = scoreConfigIds
            self.description = description
        }
    }
}
