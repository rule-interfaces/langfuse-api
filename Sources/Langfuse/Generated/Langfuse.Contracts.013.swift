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

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Comments.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.GetCommentsResponse
            func create(_ request: LangfuseContracts.API.Comments.Request.Create) async throws(Langfuse.Failure) -> Langfuse.CreateCommentResponse
            func get(commentId: String) async throws(Langfuse.Failure) -> Langfuse.Comment
        }
    }
}

extension LangfuseContracts.API.Comments: HTTP.Interface {}

extension LangfuseContracts.API.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/comments"
        HTTP.Query.form(LangfuseContracts.API.Comments.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/comments"
        HTTP.Body.json(LangfuseContracts.API.Comments.Request.Create.self)
    }
}

extension LangfuseContracts.API.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/comments"
        \.commentId
    }
}

extension LangfuseContracts.API.Comments {
    public enum Request {}
}

extension LangfuseContracts.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?
        @Named("objectType")
        public var objectType: String?
        @Named("objectId")
        public var objectId: String?
        @Named("authorUserId")
        public var authorUserId: String?

        public init(page: Int64? = nil, limit: Int64? = nil, objectType: String? = nil, objectId: String? = nil, authorUserId: String? = nil) {
            self.page = page
            self.limit = limit
            self.objectType = objectType
            self.objectId = objectId
            self.authorUserId = authorUserId
        }
    }
}

extension LangfuseContracts.API.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("objectType")
        public var objectType: String
        @Named("objectId")
        public var objectId: String
        public var content: String
        @Named("authorUserId")
        public var authorUserId: String?

        public init(projectId: String, objectType: String, objectId: String, content: String, authorUserId: String? = nil) {
            self.projectId = projectId
            self.objectType = objectType
            self.objectId = objectId
            self.content = content
            self.authorUserId = authorUserId
        }
    }
}
