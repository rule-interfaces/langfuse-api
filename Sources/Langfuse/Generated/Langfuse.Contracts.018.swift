public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Langfuse_Types

extension LangfuseContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluators: Evaluators.Interface, Sendable {
        public protocol Interface {
            var versions: LangfuseContracts.API.V2.Evaluators.Versions { get }
            func list(_ query: LangfuseContracts.API.V2.Evaluators.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.EvaluatorsPage
            func create(_ request: Langfuse.CreateEvaluatorRequest) async throws(Langfuse.Failure) -> Langfuse.Evaluator
            func get(evaluatorId: String) async throws(Langfuse.Failure) -> Langfuse.Evaluator
            func update(evaluatorId: String, _ request: Langfuse.UpdateEvaluatorRequest) async throws(Langfuse.Failure) -> Langfuse.Evaluator
            func delete(evaluatorId: String) async throws(Langfuse.Failure) -> Langfuse.DeletedEvaluator
        }
    }
}

extension LangfuseContracts.API.V2.Evaluators: HTTP.Interface {}

extension LangfuseContracts.API.V2.Evaluators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/evaluators"
        HTTP.Query.form(LangfuseContracts.API.V2.Evaluators.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V2.Evaluators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/v2/evaluators"
        HTTP.Body.json(Langfuse.CreateEvaluatorRequest.self)
    }
}

extension LangfuseContracts.API.V2.Evaluators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/evaluators"
        \.evaluatorId
    }
}

extension LangfuseContracts.API.V2.Evaluators.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/v2/evaluators"
        \.evaluatorId
        HTTP.Body.json(Langfuse.UpdateEvaluatorRequest.self)
    }
}

extension LangfuseContracts.API.V2.Evaluators.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/v2/evaluators"
        \.evaluatorId
    }
}

extension LangfuseContracts.API.V2.Evaluators {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Evaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}
