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

extension LangfuseContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Unstable.Topics.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicList
            func get(topicStableId: String, _ query: LangfuseContracts.API.Unstable.Topics.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicWithStatus
        }
    }
}

extension LangfuseContracts.API.Unstable.Topics: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.Topics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topics"
        HTTP.Query.form(LangfuseContracts.API.Unstable.Topics.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.Topics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topics"
        \.topicStableId
        HTTP.Query.form(LangfuseContracts.API.Unstable.Topics.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.Topics {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("fromTimestamp")
        public var fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toTimestamp")
        public var toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("mapId")
        public var mapId: String?
        @Named("mapName")
        public var mapName: String?
        @Named("mapKind")
        public var mapKind: LangfuseContracts.API.Unstable.Topics.Request.ListQuery.MapKind?
        @Named("facetId")
        public var facetId: String?
        @Named("facetName")
        public var facetName: String?
        public var filter: String?
        @Named("orderBy")
        public var orderBy: LangfuseContracts.API.Unstable.Topics.Request.ListQuery.OrderBy?
        public var page: Int64?
        public var limit: Int64?

        public init(
            fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mapId: String? = nil,
            mapName: String? = nil,
            mapKind: LangfuseContracts.API.Unstable.Topics.Request.ListQuery.MapKind? = nil,
            facetId: String? = nil,
            facetName: String? = nil,
            filter: String? = nil,
            orderBy: LangfuseContracts.API.Unstable.Topics.Request.ListQuery.OrderBy? = nil,
            page: Int64? = nil,
            limit: Int64? = nil
        ) {
            self.fromTimestamp = fromTimestamp
            self.toTimestamp = toTimestamp
            self.mapId = mapId
            self.mapName = mapName
            self.mapKind = mapKind
            self.facetId = facetId
            self.facetName = facetName
            self.filter = filter
            self.orderBy = orderBy
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.Unstable.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("fromTimestamp")
        public var fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toTimestamp")
        public var toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("mapId")
        public var mapId: String?
        @Named("mapName")
        public var mapName: String?
        @Named("mapKind")
        public var mapKind: LangfuseContracts.API.Unstable.Topics.Request.GetQuery.MapKind?

        public init(
            fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mapId: String? = nil,
            mapName: String? = nil,
            mapKind: LangfuseContracts.API.Unstable.Topics.Request.GetQuery.MapKind? = nil
        ) {
            self.fromTimestamp = fromTimestamp
            self.toTimestamp = toTimestamp
            self.mapId = mapId
            self.mapName = mapName
            self.mapKind = mapKind
        }
    }
}

extension LangfuseContracts.API.Unstable.Topics.Request.ListQuery.MapKind {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.Topics.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.Topics.Request.ListQuery {
    public enum MapKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live
        case snapshot
    }
}

extension LangfuseContracts.API.Unstable.Topics.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case traceCountDesc = "traceCount.desc"
        case traceCountAsc = "traceCount.asc"
        case nameAsc = "name.asc"
        case nameDesc = "name.desc"
    }
}

extension LangfuseContracts.API.Unstable.Topics.Request.GetQuery.MapKind {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.Topics.Request.GetQuery {
    public enum MapKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live
        case snapshot
    }
}
