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
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            var files: LangfuseContracts.API.Skills.Files { get }
            var versions: LangfuseContracts.API.Skills.Versions { get }
            func list(_ query: LangfuseContracts.API.Skills.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.SkillMetaListResponse
            func create(_ request: LangfuseContracts.API.Skills.Request.Create) async throws(Langfuse.Failure) -> Langfuse.SkillVersion
            func get(skillName: String, _ query: LangfuseContracts.API.Skills.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.SkillVersion
            func update(skillName: String, _ request: LangfuseContracts.API.Skills.Request.Update) async throws(Langfuse.Failure) -> Langfuse.SkillVersion
        }
    }
}

extension LangfuseContracts.API.Skills: HTTP.Interface {}

extension LangfuseContracts.API.Skills.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/skills"
        HTTP.Query.form(LangfuseContracts.API.Skills.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Skills.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/skills"
        HTTP.Body.json(LangfuseContracts.API.Skills.Request.Create.self)
    }
}

extension LangfuseContracts.API.Skills.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/skills"
        \.skillName
        HTTP.Query.form(LangfuseContracts.API.Skills.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.Skills.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/skills"
        \.skillName
        HTTP.Body.json(LangfuseContracts.API.Skills.Request.Update.self)
    }
}

extension LangfuseContracts.API.Skills {
    public enum Request {}
}

extension LangfuseContracts.API.Skills.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var search: String?
        public var tag: String?
        public var page: Int64?
        public var limit: Int64?
        @Named("fromUpdatedAt")
        public var fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toUpdatedAt")
        public var toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String? = nil,
            search: String? = nil,
            tag: String? = nil,
            page: Int64? = nil,
            limit: Int64? = nil,
            fromUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.search = search
            self.tag = tag
            self.page = page
            self.limit = limit
            self.fromUpdatedAt = fromUpdatedAt
            self.toUpdatedAt = toUpdatedAt
        }
    }
}

extension LangfuseContracts.API.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: [Langfuse.SkillVersionFileCreateInput]
        @Named("commitMessage")
        public var commitMessage: String?

        public init(files: [Langfuse.SkillVersionFileCreateInput], commitMessage: String? = nil) {
            self.files = files
            self.commitMessage = commitMessage
        }
    }
}

extension LangfuseContracts.API.Skills.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?
        public var label: String?
        @Named("includeContent")
        public var includeContent: Bool?

        public init(version: Int64? = nil, label: String? = nil, includeContent: Bool? = nil) {
            self.version = version
            self.label = label
            self.includeContent = includeContent
        }
    }
}

extension LangfuseContracts.API.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var tags: [String]

        public init(tags: [String]) {
            self.tags = tags
        }
    }
}
