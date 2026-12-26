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
    public struct TopicSummaries: TopicSummaries.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicSummaryList
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicSummaries: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.TopicSummaries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topic-summaries"
        HTTP.Query.form(LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicSummaries {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.TopicSummaries.Request {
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
        public var mapKind: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.MapKind?
        @Named("facetId")
        public var facetId: String?
        @Named("facetName")
        public var facetName: String?
        @Named("topicStableId")
        public var topicStableId: String?
        @Named("topicName")
        public var topicName: String?
        @Named("traceId")
        public var traceId: String?
        public var state: String?
        @Named("assignmentStatus")
        public var assignmentStatus: String?
        public var filter: String?
        @Named("truncateSummaries")
        public var truncateSummaries: Bool?
        @Named("orderBy")
        public var orderBy: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.OrderBy?
        public var limit: Int64?
        public var cursor: String?

        public init(
            fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mapId: String? = nil,
            mapName: String? = nil,
            mapKind: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.MapKind? = nil,
            facetId: String? = nil,
            facetName: String? = nil,
            topicStableId: String? = nil,
            topicName: String? = nil,
            traceId: String? = nil,
            state: String? = nil,
            assignmentStatus: String? = nil,
            filter: String? = nil,
            truncateSummaries: Bool? = nil,
            orderBy: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.OrderBy? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.fromTimestamp = fromTimestamp
            self.toTimestamp = toTimestamp
            self.mapId = mapId
            self.mapName = mapName
            self.mapKind = mapKind
            self.facetId = facetId
            self.facetName = facetName
            self.topicStableId = topicStableId
            self.topicName = topicName
            self.traceId = traceId
            self.state = state
            self.assignmentStatus = assignmentStatus
            self.filter = filter
            self.truncateSummaries = truncateSummaries
            self.orderBy = orderBy
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.MapKind {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery {
    public enum MapKind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live
        case snapshot
    }
}

extension LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case timestampDesc = "timestamp.desc"
        case timestampAsc = "timestamp.asc"
    }
}
