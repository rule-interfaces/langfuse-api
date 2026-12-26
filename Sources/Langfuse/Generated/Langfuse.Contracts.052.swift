import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            func delete(traceId: String) async throws(Langfuse.Failure) -> Langfuse.DeleteTraceResponse
            func delete(_ request: LangfuseContracts.API.Traces.Request.DeleteRequest) async throws(Langfuse.Failure) -> Langfuse.DeleteTraceResponse
        }
    }
}

extension LangfuseContracts.API.Traces: HTTP.Interface {}

extension LangfuseContracts.API.Traces.DeleteTraceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/traces"
        \.traceId
    }
}

extension LangfuseContracts.API.Traces.DeleteRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/traces"
        HTTP.Body.json(LangfuseContracts.API.Traces.Request.DeleteRequest.self)
    }
}

extension LangfuseContracts.API.Traces {
    public enum Request {}
}

extension LangfuseContracts.API.Traces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        @Named("traceIds")
        public var traceIds: [String]

        public init(traceIds: [String]) {
            self.traceIds = traceIds
        }
    }
}
