import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            func create(
                queueId: String,
                _ request: LangfuseContracts.API.AnnotationQueues.Assignments.Request.Create
            ) async throws(Langfuse.Failure) -> Langfuse.CreateAnnotationQueueAssignmentResponse
            func delete(
                queueId: String,
                _ request: LangfuseContracts.API.AnnotationQueues.Assignments.Request.Delete
            ) async throws(Langfuse.Failure) -> Langfuse.DeleteAnnotationQueueAssignmentResponse
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Assignments: HTTP.Interface {}

extension LangfuseContracts.API.AnnotationQueues.Assignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/annotation-queues"
        \.queueId
        "assignments"
        HTTP.Body.json(LangfuseContracts.API.AnnotationQueues.Assignments.Request.Create.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Assignments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/annotation-queues"
        \.queueId
        "assignments"
        HTTP.Body.json(LangfuseContracts.API.AnnotationQueues.Assignments.Request.Delete.self)
    }
}

extension LangfuseContracts.API.AnnotationQueues.Assignments {
    public enum Request {}
}

extension LangfuseContracts.API.AnnotationQueues.Assignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension LangfuseContracts.API.AnnotationQueues.Assignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}
