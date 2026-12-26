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
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangfuseContracts.API.V2.Metrics.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.MetricsV2Response
        }
    }
}

extension LangfuseContracts.API.V2.Metrics: HTTP.Interface {}

extension LangfuseContracts.API.V2.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/metrics"
        HTTP.Query.form(LangfuseContracts.API.V2.Metrics.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.V2.Metrics {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}
