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
    public struct Observations: Observations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.V2.Observations.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.ObservationsV2Response
        }
    }
}

extension LangfuseContracts.API.V2.Observations: HTTP.Interface {}

extension LangfuseContracts.API.V2.Observations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/observations"
        HTTP.Query.form(LangfuseContracts.API.V2.Observations.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V2.Observations {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Observations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        @Named("expandMetadata")
        public var expandMetadata: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("parseIoAsJson")
        public var parseIoAsJson: Bool?
        public var name: String?
        @Named("userId")
        public var userId: String?
        @Named("sessionId")
        public var sessionId: String?
        public var type: String?
        @Named("traceId")
        public var traceId: String?
        public var level: LangfuseContracts.API.V2.Observations.Request.ListQuery.Level?
        @Named("parentObservationId")
        public var parentObservationId: String?
        @Named("isRootObservation")
        public var isRootObservation: Bool?
        public var environment: [String]?
        @Named("fromStartTime")
        public var fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toStartTime")
        public var toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?
        public var filter: String?

        public init(
            fields: String? = nil,
            expandMetadata: String? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            parseIoAsJson: Bool? = nil,
            name: String? = nil,
            userId: String? = nil,
            sessionId: String? = nil,
            type: String? = nil,
            traceId: String? = nil,
            level: LangfuseContracts.API.V2.Observations.Request.ListQuery.Level? = nil,
            parentObservationId: String? = nil,
            isRootObservation: Bool? = nil,
            environment: [String]? = nil,
            fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil,
            filter: String? = nil
        ) {
            self.fields = fields
            self.expandMetadata = expandMetadata
            self.limit = limit
            self.cursor = cursor
            self.parseIoAsJson = parseIoAsJson
            self.name = name
            self.userId = userId
            self.sessionId = sessionId
            self.type = type
            self.traceId = traceId
            self.level = level
            self.parentObservationId = parentObservationId
            self.isRootObservation = isRootObservation
            self.environment = environment
            self.fromStartTime = fromStartTime
            self.toStartTime = toStartTime
            self.version = version
            self.filter = filter
        }
    }
}

extension LangfuseContracts.API.V2.Observations.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.V2.Observations.Request.ListQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case debug = "DEBUG"
        case `default` = "DEFAULT"
        case warning = "WARNING"
        case error = "ERROR"
    }
}
