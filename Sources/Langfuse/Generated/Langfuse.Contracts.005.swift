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

extension LangfuseContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LlmConnections: LlmConnections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Organizations.LlmConnections.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedLlmConnections
            func upsert(_ request: LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.LlmConnection
            func delete(id: String) async throws(Langfuse.Failure) -> Langfuse.DeleteLlmConnectionResponse
        }
    }
}

extension LangfuseContracts.API.Organizations.LlmConnections: HTTP.Interface {}

extension LangfuseContracts.API.Organizations.LlmConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/organizations/llm-connections"
        HTTP.Query.form(LangfuseContracts.API.Organizations.LlmConnections.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Organizations.LlmConnections.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/organizations/llm-connections"
        HTTP.Body.json(LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Organizations.LlmConnections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/organizations/llm-connections"
        \.id
    }
}

extension LangfuseContracts.API.Organizations.LlmConnections {
    public enum Request {}
}

extension LangfuseContracts.API.Organizations.LlmConnections.Request {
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

extension LangfuseContracts.API.Organizations.LlmConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var adapter: LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert.Adapter
        @Named("secretKey")
        public var secretKey: String
        @Named("baseURL")
        public var baseUrl: String?
        @Named("customModels")
        public var customModels: [String]?
        @Named("withDefaultModels")
        public var withDefaultModels: Bool?
        @Named("extraHeaders")
        public var extraHeaders: [String: String]?
        public var config: JSON?

        public init(
            provider: String,
            adapter: LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert.Adapter,
            secretKey: String,
            baseUrl: String? = nil,
            customModels: [String]? = nil,
            withDefaultModels: Bool? = nil,
            extraHeaders: [String: String]? = nil,
            config: JSON? = nil
        ) {
            self.provider = provider
            self.adapter = adapter
            self.secretKey = secretKey
            self.baseUrl = baseUrl
            self.customModels = customModels
            self.withDefaultModels = withDefaultModels
            self.extraHeaders = extraHeaders
            self.config = config
        }
    }
}

extension LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert.Adapter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anthropic": .anthropic
            case "openai": .openai
            case "azure": .azure
            case "bedrock": .bedrock
            case "google-vertex-ai": .googleVertexAi
            case "google-ai-studio": .googleAiStudio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "anthropic"
        case .openai: "openai"
        case .azure: "azure"
        case .bedrock: "bedrock"
        case .googleVertexAi: "google-vertex-ai"
        case .googleAiStudio: "google-ai-studio"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert {
    public enum Adapter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case openai
        case azure
        case bedrock
        case googleVertexAi
        case googleAiStudio
        case other(String)
    }
}
