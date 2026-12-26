public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Langfuse.Failure) -> Langfuse.ApiKeyList
            func create(projectId: String, _ request: LangfuseContracts.API.Projects.ApiKeys.Request.Create) async throws(Langfuse.Failure) -> Langfuse.ApiKeyResponse
            func delete(projectId: String, apiKeyId: String) async throws(Langfuse.Failure) -> Langfuse.ApiKeyDeletionResponse
        }
    }
}

extension LangfuseContracts.API.Projects.ApiKeys: HTTP.Interface {}

extension LangfuseContracts.API.Projects.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/projects"
        \.projectId
        "apiKeys"
    }
}

extension LangfuseContracts.API.Projects.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/projects"
        \.projectId
        "apiKeys"
        HTTP.Body.json(LangfuseContracts.API.Projects.ApiKeys.Request.Create.self)
    }
}

extension LangfuseContracts.API.Projects.ApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/projects"
        \.projectId
        "apiKeys"
        \.apiKeyId
    }
}

extension LangfuseContracts.API.Projects.ApiKeys {
    public enum Request {}
}

extension LangfuseContracts.API.Projects.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var note: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var role: String?
        @Named("publicKey")
        public var publicKey: String?
        @Named("secretKey")
        public var secretKey: String?

        public init(name: String? = nil, note: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, role: String? = nil, publicKey: String? = nil, secretKey: String? = nil) {
            self.name = name
            self.note = note
            self.expiresAt = expiresAt
            self.role = role
            self.publicKey = publicKey
            self.secretKey = secretKey
        }
    }
}
