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
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Scim.Groups.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.ScimGroupsListResponse
            func create(_ request: LangfuseContracts.API.Scim.Groups.Request.Create) async throws(Langfuse.Failure) -> Langfuse.ScimGroup
            func get(groupId: String, _ query: LangfuseContracts.API.Scim.Groups.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.ScimGroup
            func replace(
                groupId: String,
                _ query: LangfuseContracts.API.Scim.Groups.Request.ReplaceQuery,
                _ request: LangfuseContracts.API.Scim.Groups.Request.Replace
            ) async throws(Langfuse.Failure) -> Langfuse.ScimGroup
            func update(
                groupId: String,
                _ query: LangfuseContracts.API.Scim.Groups.Request.UpdateQuery,
                _ request: LangfuseContracts.API.Scim.Groups.Request.Update
            ) async throws(Langfuse.Failure) -> Langfuse.ScimGroup
            func delete(groupId: String) async throws(Langfuse.Failure) -> JSON
        }
    }
}

extension LangfuseContracts.API.Scim.Groups: HTTP.Interface {}

extension LangfuseContracts.API.Scim.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/scim/Groups"
        HTTP.Query.form(LangfuseContracts.API.Scim.Groups.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Scim.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/scim/Groups"
        HTTP.Body.json(LangfuseContracts.API.Scim.Groups.Request.Create.self)
    }
}

extension LangfuseContracts.API.Scim.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/scim/Groups"
        \.groupId
        HTTP.Query.form(LangfuseContracts.API.Scim.Groups.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.Scim.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/scim/Groups"
        \.groupId
        HTTP.Query.form(LangfuseContracts.API.Scim.Groups.Request.ReplaceQuery.self)
        HTTP.Body.json(LangfuseContracts.API.Scim.Groups.Request.Replace.self)
    }
}

extension LangfuseContracts.API.Scim.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/scim/Groups"
        \.groupId
        HTTP.Query.form(LangfuseContracts.API.Scim.Groups.Request.UpdateQuery.self)
        HTTP.Body.json(LangfuseContracts.API.Scim.Groups.Request.Update.self)
    }
}

extension LangfuseContracts.API.Scim.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/scim/Groups"
        \.groupId
    }
}

extension LangfuseContracts.API.Scim.Groups {
    public enum Request {}
}

extension LangfuseContracts.API.Scim.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("startIndex")
        public var startIndex: Int64?
        public var count: Int64?
        @Named("excludedAttributes")
        public var excludedAttributes: String?

        public init(filter: String? = nil, startIndex: Int64? = nil, count: Int64? = nil, excludedAttributes: String? = nil) {
            self.filter = filter
            self.startIndex = startIndex
            self.count = count
            self.excludedAttributes = excludedAttributes
        }
    }
}

extension LangfuseContracts.API.Scim.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var schemas: [String]?
        @Named("externalId")
        public var externalId: String?
        public var members: [Langfuse.ScimGroupMemberReference]?

        public init(displayName: String, schemas: [String]? = nil, externalId: String? = nil, members: [Langfuse.ScimGroupMemberReference]? = nil) {
            self.displayName = displayName
            self.schemas = schemas
            self.externalId = externalId
            self.members = members
        }
    }
}

extension LangfuseContracts.API.Scim.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("excludedAttributes")
        public var excludedAttributes: String?

        public init(excludedAttributes: String? = nil) {
            self.excludedAttributes = excludedAttributes
        }
    }
}

extension LangfuseContracts.API.Scim.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("excludedAttributes")
        public var excludedAttributes: String?

        public init(excludedAttributes: String? = nil) {
            self.excludedAttributes = excludedAttributes
        }
    }
}

extension LangfuseContracts.API.Scim.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var schemas: [String]?
        @Named("externalId")
        public var externalId: String?
        public var members: [Langfuse.ScimGroupMemberReference]?

        public init(displayName: String, schemas: [String]? = nil, externalId: String? = nil, members: [Langfuse.ScimGroupMemberReference]? = nil) {
            self.displayName = displayName
            self.schemas = schemas
            self.externalId = externalId
            self.members = members
        }
    }
}

extension LangfuseContracts.API.Scim.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("excludedAttributes")
        public var excludedAttributes: String?

        public init(excludedAttributes: String? = nil) {
            self.excludedAttributes = excludedAttributes
        }
    }
}

extension LangfuseContracts.API.Scim.Groups.Request {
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
