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
    public struct Scores: Scores.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.V3.Scores.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.GetScoresV3Response
        }
    }
}

extension LangfuseContracts.API.V3.Scores: HTTP.Interface {}

extension LangfuseContracts.API.V3.Scores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v3/scores"
        HTTP.Query.form(LangfuseContracts.API.V3.Scores.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V3.Scores {
    public enum Request {}
}

extension LangfuseContracts.API.V3.Scores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var fields: String?
        public var id: String?
        public var name: String?
        public var source: String?
        @Named("dataType")
        public var dataType: String?
        public var environment: String?
        @Named("configId")
        public var configId: String?
        @Named("queueId")
        public var queueId: String?
        @Named("authorUserId")
        public var authorUserId: String?
        public var value: String?
        @Named("valueMin")
        public var valueMin: Double?
        @Named("valueMax")
        public var valueMax: Double?
        @Named("traceId")
        public var traceId: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("observationId")
        public var observationId: String?
        @Named("experimentId")
        public var experimentId: String?
        @Named("fromTimestamp")
        public var fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toTimestamp")
        public var toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            fields: String? = nil,
            id: String? = nil,
            name: String? = nil,
            source: String? = nil,
            dataType: String? = nil,
            environment: String? = nil,
            configId: String? = nil,
            queueId: String? = nil,
            authorUserId: String? = nil,
            value: String? = nil,
            valueMin: Double? = nil,
            valueMax: Double? = nil,
            traceId: String? = nil,
            sessionId: String? = nil,
            observationId: String? = nil,
            experimentId: String? = nil,
            fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.fields = fields
            self.id = id
            self.name = name
            self.source = source
            self.dataType = dataType
            self.environment = environment
            self.configId = configId
            self.queueId = queueId
            self.authorUserId = authorUserId
            self.value = value
            self.valueMin = valueMin
            self.valueMax = valueMax
            self.traceId = traceId
            self.sessionId = sessionId
            self.observationId = observationId
            self.experimentId = experimentId
            self.fromTimestamp = fromTimestamp
            self.toTimestamp = toTimestamp
        }
    }
}
