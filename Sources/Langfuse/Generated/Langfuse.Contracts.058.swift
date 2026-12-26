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

extension LangfuseContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicMaps: TopicMaps.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapList
            func create(_ request: Langfuse.UnstableCreateTopicMapRequest) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapDetail
            func get(mapId: String, _ query: LangfuseContracts.API.Unstable.TopicMaps.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapDetail
            func update(mapId: String, _ request: LangfuseContracts.API.Unstable.TopicMaps.Request.Update) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapDetail
            func delete(mapId: String, _ request: LangfuseContracts.API.Unstable.TopicMaps.Request.Delete) async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteTopicMapResponse
            func refresh(mapId: String, _ request: LangfuseContracts.API.Unstable.TopicMaps.Request.Refresh) async throws(Langfuse.Failure) -> Langfuse.UnstableRefreshTopicMapResponse
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.TopicMaps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topic-maps"
        HTTP.Query.form(LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/topic-maps"
        HTTP.Body.json(Langfuse.UnstableCreateTopicMapRequest.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topic-maps"
        \.mapId
        HTTP.Query.form(LangfuseContracts.API.Unstable.TopicMaps.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/unstable/topic-maps"
        \.mapId
        HTTP.Body.json(LangfuseContracts.API.Unstable.TopicMaps.Request.Update.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/unstable/topic-maps"
        \.mapId
        HTTP.Body.json(LangfuseContracts.API.Unstable.TopicMaps.Request.Delete.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/topic-maps"
        \.mapId
        "refresh"
        HTTP.Body.json(LangfuseContracts.API.Unstable.TopicMaps.Request.Refresh.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var kind: LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery.Kind?
        public var name: String?
        public var enabled: Bool?
        public var status: String?
        public var filter: String?
        public var page: Int64?
        public var limit: Int64?

        public init(
            kind: LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery.Kind? = nil,
            name: String? = nil,
            enabled: Bool? = nil,
            status: String? = nil,
            filter: String? = nil,
            page: Int64? = nil,
            limit: Int64? = nil
        ) {
            self.kind = kind
            self.name = name
            self.enabled = enabled
            self.status = status
            self.filter = filter
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("refreshRequestId")
        public var refreshRequestId: String?

        public init(refreshRequestId: String? = nil) {
            self.refreshRequestId = refreshRequestId
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ifRevision")
        public var ifRevision: String
        public var name: String?
        public var filter: [Langfuse.EvaluationRuleFilter]?
        public var sampling: Double?
        public var enabled: Bool?
        @Named("facetIds")
        public var facetIds: [String]?

        public init(ifRevision: String, name: String? = nil, filter: [Langfuse.EvaluationRuleFilter]? = nil, sampling: Double? = nil, enabled: Bool? = nil, facetIds: [String]? = nil) {
            self.ifRevision = ifRevision
            self.name = name
            self.filter = filter
            self.sampling = sampling
            self.enabled = enabled
            self.facetIds = facetIds
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("ifRevision")
        public var ifRevision: String
        public var confirm: Bool

        public init(ifRevision: String, confirm: Bool) {
            self.ifRevision = ifRevision
            self.confirm = confirm
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        @Named("requestId")
        public var requestId: String

        public init(requestId: String) {
            self.requestId = requestId
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live
        case snapshot
    }
}
