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
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var memberships: LangfuseContracts.API.Projects.Memberships { get }
            var apiKeys: LangfuseContracts.API.Projects.ApiKeys { get }
            func get() async throws(Langfuse.Failure) -> Langfuse.Projects
            func create(_ request: LangfuseContracts.API.Projects.Request.Create) async throws(Langfuse.Failure) -> Langfuse.Project
            func update(projectId: String, _ request: LangfuseContracts.API.Projects.Request.Update) async throws(Langfuse.Failure) -> Langfuse.Project
            func delete(projectId: String) async throws(Langfuse.Failure) -> Langfuse.ProjectDeletionResponse
        }
    }
}

extension LangfuseContracts.API.Projects: HTTP.Interface {}

extension LangfuseContracts.API.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/projects"
    }
}

extension LangfuseContracts.API.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/projects"
        HTTP.Body.json(LangfuseContracts.API.Projects.Request.Create.self)
    }
}

extension LangfuseContracts.API.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/projects"
        \.projectId
        HTTP.Body.json(LangfuseContracts.API.Projects.Request.Update.self)
    }
}

extension LangfuseContracts.API.Projects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/projects"
        \.projectId
    }
}

extension LangfuseContracts.API.Projects {
    public enum Request {}
}

extension LangfuseContracts.API.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var retention: Int64
        public var metadata: JSON?

        public init(name: String, retention: Int64, metadata: JSON? = nil) {
            self.name = name
            self.retention = retention
            self.metadata = metadata
        }
    }
}

extension LangfuseContracts.API.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var metadata: JSON?
        public var retention: Int64?

        public init(name: String, metadata: JSON? = nil, retention: Int64? = nil) {
            self.name = name
            self.metadata = metadata
            self.retention = retention
        }
    }
}
