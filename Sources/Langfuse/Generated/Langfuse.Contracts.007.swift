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
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Organizations.Memberships.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.MembershipsResponse
            func upsert(_ request: LangfuseContracts.API.Organizations.Memberships.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.MembershipResponse
            func delete(_ request: LangfuseContracts.API.Organizations.Memberships.Request.Delete) async throws(Langfuse.Failure) -> Langfuse.MembershipDeletionResponse
        }
    }
}

extension LangfuseContracts.API.Organizations.Memberships: HTTP.Interface {}

extension LangfuseContracts.API.Organizations.Memberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/organizations/memberships"
        HTTP.Query.form(LangfuseContracts.API.Organizations.Memberships.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Organizations.Memberships.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/organizations/memberships"
        HTTP.Body.json(LangfuseContracts.API.Organizations.Memberships.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Organizations.Memberships.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/organizations/memberships"
        HTTP.Body.json(LangfuseContracts.API.Organizations.Memberships.Request.Delete.self)
    }
}

extension LangfuseContracts.API.Organizations.Memberships {
    public enum Request {}
}

extension LangfuseContracts.API.Organizations.Memberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}

extension LangfuseContracts.API.Organizations.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        public var role: LangfuseContracts.API.Organizations.Memberships.Request.Upsert.Role

        public init(userId: String, role: LangfuseContracts.API.Organizations.Memberships.Request.Upsert.Role) {
            self.userId = userId
            self.role = role
        }
    }
}

extension LangfuseContracts.API.Organizations.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension LangfuseContracts.API.Organizations.Memberships.Request.Upsert.Role {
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

extension LangfuseContracts.API.Organizations.Memberships.Request.Upsert {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case member
        case viewer
        case other(String)
    }
}
