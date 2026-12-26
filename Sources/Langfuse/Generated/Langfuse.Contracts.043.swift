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

extension LangfuseContracts.API.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Scim.Users.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.ScimUsersListResponse
            func create(_ request: LangfuseContracts.API.Scim.Users.Request.Create) async throws(Langfuse.Failure) -> Langfuse.ScimUser
            func get(userId: String) async throws(Langfuse.Failure) -> Langfuse.ScimUser
            func replace(userId: String, _ request: LangfuseContracts.API.Scim.Users.Request.Replace) async throws(Langfuse.Failure) -> Langfuse.ScimUser
            func update(userId: String, _ request: LangfuseContracts.API.Scim.Users.Request.Update) async throws(Langfuse.Failure) -> Langfuse.ScimUser
            func delete(userId: String) async throws(Langfuse.Failure) -> JSON
        }
    }
}

extension LangfuseContracts.API.Scim.Users: HTTP.Interface {}

extension LangfuseContracts.API.Scim.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/scim/Users"
        HTTP.Query.form(LangfuseContracts.API.Scim.Users.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Scim.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/scim/Users"
        HTTP.Body.json(LangfuseContracts.API.Scim.Users.Request.Create.self)
    }
}

extension LangfuseContracts.API.Scim.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/scim/Users"
        \.userId
    }
}

extension LangfuseContracts.API.Scim.Users.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/scim/Users"
        \.userId
        HTTP.Body.json(LangfuseContracts.API.Scim.Users.Request.Replace.self)
    }
}

extension LangfuseContracts.API.Scim.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/scim/Users"
        \.userId
        HTTP.Body.json(LangfuseContracts.API.Scim.Users.Request.Update.self)
    }
}

extension LangfuseContracts.API.Scim.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/scim/Users"
        \.userId
    }
}

extension LangfuseContracts.API.Scim.Users {
    public enum Request {}
}

extension LangfuseContracts.API.Scim.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("startIndex")
        public var startIndex: Int64?
        public var count: Int64?

        public init(filter: String? = nil, startIndex: Int64? = nil, count: Int64? = nil) {
            self.filter = filter
            self.startIndex = startIndex
            self.count = count
        }
    }
}

extension LangfuseContracts.API.Scim.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        public var name: Langfuse.ScimName
        public var emails: [Langfuse.ScimEmail]?
        public var active: Bool?
        public var password: String?

        public init(userName: String, name: Langfuse.ScimName, emails: [Langfuse.ScimEmail]? = nil, active: Bool? = nil, password: String? = nil) {
            self.userName = userName
            self.name = name
            self.emails = emails
            self.active = active
            self.password = password
        }
    }
}

extension LangfuseContracts.API.Scim.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        public var active: Bool?
        public var roles: [String]?

        public init(schemas: [String], active: Bool? = nil, roles: [String]? = nil) {
            self.schemas = schemas
            self.active = active
            self.roles = roles
        }
    }
}

extension LangfuseContracts.API.Scim.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        @Named("Operations")
        public var operations: [Langfuse.ScimPatchOperation]

        public init(schemas: [String], operations: [Langfuse.ScimPatchOperation]) {
            self.schemas = schemas
            self.operations = operations
        }
    }
}
