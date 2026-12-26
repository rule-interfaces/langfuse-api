import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Langfuse.Failure) -> Langfuse.MembershipsResponse
            func upsert(projectId: String, _ request: LangfuseContracts.API.Projects.Memberships.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.MembershipResponse
            func delete(projectId: String, _ request: LangfuseContracts.API.Projects.Memberships.Request.Delete) async throws(Langfuse.Failure) -> Langfuse.MembershipDeletionResponse
        }
    }
}

extension LangfuseContracts.API.Projects.Memberships: HTTP.Interface {}

extension LangfuseContracts.API.Projects.Memberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/projects"
        \.projectId
        "memberships"
    }
}

extension LangfuseContracts.API.Projects.Memberships.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/projects"
        \.projectId
        "memberships"
        HTTP.Body.json(LangfuseContracts.API.Projects.Memberships.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Projects.Memberships.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/projects"
        \.projectId
        "memberships"
        HTTP.Body.json(LangfuseContracts.API.Projects.Memberships.Request.Delete.self)
    }
}

extension LangfuseContracts.API.Projects.Memberships {
    public enum Request {}
}

extension LangfuseContracts.API.Projects.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        public var role: LangfuseContracts.API.Projects.Memberships.Request.Upsert.Role

        public init(userId: String, role: LangfuseContracts.API.Projects.Memberships.Request.Upsert.Role) {
            self.userId = userId
            self.role = role
        }
    }
}

extension LangfuseContracts.API.Projects.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension LangfuseContracts.API.Projects.Memberships.Request.Upsert.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "ADMIN": .admin
            case "MEMBER": .member
            case "VIEWER": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .admin: "ADMIN"
        case .member: "MEMBER"
        case .viewer: "VIEWER"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Projects.Memberships.Request.Upsert {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case member
        case viewer
        case other(String)
    }
}
