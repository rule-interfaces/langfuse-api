import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Otel.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders, _ request: LangfuseContracts.API.Otel.V1.Traces.Request.Create) async throws(Langfuse.Failure) -> JSON
        }
    }
}

extension LangfuseContracts.API.Otel.V1.Traces: HTTP.Interface {}

extension LangfuseContracts.API.Otel.V1.Traces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/otel/v1/traces"
        HTTP.Header.record(LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders.self)
        HTTP.Body.json(LangfuseContracts.API.Otel.V1.Traces.Request.Create.self)
    }
}

extension LangfuseContracts.API.Otel.V1.Traces {
    public enum Request {}
}

extension LangfuseContracts.API.Otel.V1.Traces.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xLangfuseIngestionVersion: String?

        public init(xLangfuseIngestionVersion: String? = nil) {
            self.xLangfuseIngestionVersion = xLangfuseIngestionVersion
        }
    }
}

extension LangfuseContracts.API.Otel.V1.Traces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("resourceSpans")
        public var resourceSpans: [Langfuse.OtelResourceSpan]

        public init(resourceSpans: [Langfuse.OtelResourceSpan]) {
            self.resourceSpans = resourceSpans
        }
    }
}

extension LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders {
    public static var names: [String] { ["x-langfuse-ingestion-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xLangfuseIngestionVersion: values.xLangfuseIngestionVersion)
    }

    public var values: Values { .init(xLangfuseIngestionVersion: xLangfuseIngestionVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-langfuse-ingestion-version")
        public var xLangfuseIngestionVersion: String?

        public init(xLangfuseIngestionVersion: String? = nil) {
            self.xLangfuseIngestionVersion = xLangfuseIngestionVersion
        }
    }
}
