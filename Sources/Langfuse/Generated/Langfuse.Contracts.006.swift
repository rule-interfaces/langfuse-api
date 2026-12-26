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
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Organizations.Models.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedOrganizationModels
            func upsert(_ request: LangfuseContracts.API.Organizations.Models.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.OrganizationModel
            func get(id: String) async throws(Langfuse.Failure) -> Langfuse.OrganizationModel
            func delete(id: String) async throws(Langfuse.Failure) -> Langfuse.DeleteOrganizationModelResponse
        }
    }
}

extension LangfuseContracts.API.Organizations.Models: HTTP.Interface {}

extension LangfuseContracts.API.Organizations.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/organizations/models"
        HTTP.Query.form(LangfuseContracts.API.Organizations.Models.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Organizations.Models.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/organizations/models"
        HTTP.Body.json(LangfuseContracts.API.Organizations.Models.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Organizations.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/organizations/models"
        \.id
    }
}

extension LangfuseContracts.API.Organizations.Models.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/organizations/models"
        \.id
    }
}

extension LangfuseContracts.API.Organizations.Models {
    public enum Request {}
}

extension LangfuseContracts.API.Organizations.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?
        public var scope: LangfuseContracts.API.Organizations.Models.Request.ListQuery.Scope?
        public var search: String?

        public init(page: Int64? = nil, limit: Int64? = nil, scope: LangfuseContracts.API.Organizations.Models.Request.ListQuery.Scope? = nil, search: String? = nil) {
            self.page = page
            self.limit = limit
            self.scope = scope
            self.search = search
        }
    }
}

extension LangfuseContracts.API.Organizations.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("modelName")
        public var modelName: String
        @Named("matchPattern")
        public var matchPattern: String
        @Named("pricingTiers")
        public var pricingTiers: [Langfuse.PricingTierInput]

        public init(modelName: String, matchPattern: String, pricingTiers: [Langfuse.PricingTierInput]) {
            self.modelName = modelName
            self.matchPattern = matchPattern
            self.pricingTiers = pricingTiers
        }
    }
}

extension LangfuseContracts.API.Organizations.Models.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Organizations.Models.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization = "ORGANIZATION"
        case langfuse = "LANGFUSE"
        case all = "ALL"
    }
}
