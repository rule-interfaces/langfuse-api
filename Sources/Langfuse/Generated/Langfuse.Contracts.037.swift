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

extension LangfuseContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prompts: Prompts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.V3.Prompts.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PromptMetaListV3Response
        }
    }
}

extension LangfuseContracts.API.V3.Prompts: HTTP.Interface {}

extension LangfuseContracts.API.V3.Prompts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v3/prompts"
        HTTP.Query.form(LangfuseContracts.API.V3.Prompts.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V3.Prompts {
    public enum Request {}
}

extension LangfuseContracts.API.V3.Prompts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var label: String?
        public var tag: String?
        public var version: Int64?
        public var cursor: String?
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
            version: Int64? = nil,
            cursor: String? = nil,
            limit: Int64? = nil,
            fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filter: String? = nil
        ) {
            self.name = name
            self.label = label
            self.tag = tag
            self.version = version
            self.cursor = cursor
            self.limit = limit
            self.fromUpdatedAt = fromUpdatedAt
            self.toUpdatedAt = toUpdatedAt
            self.filter = filter
        }
    }
}
