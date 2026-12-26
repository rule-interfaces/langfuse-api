public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Langfuse_Types

extension LangfuseContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prompts: Prompts.Interface, Sendable {
        public protocol Interface {
            var versions: LangfuseContracts.API.V2.Prompts.Versions { get }
            func get(promptName: String, _ query: LangfuseContracts.API.V2.Prompts.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.Prompt
            func delete(promptName: String, _ query: LangfuseContracts.API.V2.Prompts.Request.DeleteQuery) async throws(Langfuse.Failure)
            func list(_ query: LangfuseContracts.API.V2.Prompts.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PromptMetaListResponse
            func create(_ request: Langfuse.CreatePromptRequest) async throws(Langfuse.Failure) -> Langfuse.Prompt
        }
    }
}

extension LangfuseContracts.API.V2.Prompts: HTTP.Interface {}

extension LangfuseContracts.API.V2.Prompts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/prompts"
        \.promptName
        HTTP.Query.form(LangfuseContracts.API.V2.Prompts.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.V2.Prompts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/v2/prompts"
        \.promptName
        HTTP.Query.form(LangfuseContracts.API.V2.Prompts.Request.DeleteQuery.self)
    }
}

extension LangfuseContracts.API.V2.Prompts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/prompts"
        HTTP.Query.form(LangfuseContracts.API.V2.Prompts.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V2.Prompts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/v2/prompts"
        HTTP.Body.json(Langfuse.CreatePromptRequest.self)
    }
}

extension LangfuseContracts.API.V2.Prompts {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Prompts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?
        public var label: String?
        public var resolve: Bool?

        public init(version: Int64? = nil, label: String? = nil, resolve: Bool? = nil) {
            self.version = version
            self.label = label
            self.resolve = resolve
        }
    }
}

extension LangfuseContracts.API.V2.Prompts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var label: String?
        public var version: Int64?

        public init(label: String? = nil, version: Int64? = nil) {
            self.label = label
            self.version = version
        }
    }
}

extension LangfuseContracts.API.V2.Prompts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var label: String?
        public var tag: String?
        public var page: Int64?
        public var limit: Int64?
        @Named("fromUpdatedAt")
        public var fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toUpdatedAt")
        public var toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filter: String?

        public init(
            name: String? = nil,
            label: String? = nil,
            tag: String? = nil,
            page: Int64? = nil,
            limit: Int64? = nil,
            fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filter: String? = nil
        ) {
            self.name = name
            self.label = label
            self.tag = tag
            self.page = page
            self.limit = limit
            self.fromUpdatedAt = fromUpdatedAt
            self.toUpdatedAt = toUpdatedAt
            self.filter = filter
        }
    }
}
