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

extension LangfuseContracts.API.V2.Evaluators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(evaluatorId: String, _ query: LangfuseContracts.API.V2.Evaluators.Versions.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.EvaluatorVersionsPage
        }
    }
}

extension LangfuseContracts.API.V2.Evaluators.Versions: HTTP.Interface {}

extension LangfuseContracts.API.V2.Evaluators.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/evaluators"
        \.evaluatorId
        "versions"
        HTTP.Query.form(LangfuseContracts.API.V2.Evaluators.Versions.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V2.Evaluators.Versions {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Evaluators.Versions.Request {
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
