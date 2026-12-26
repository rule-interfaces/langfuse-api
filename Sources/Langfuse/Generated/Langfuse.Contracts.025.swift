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

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExperimentItems: ExperimentItems.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.ExperimentItems.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.ExperimentItemsResponse
        }
    }
}

extension LangfuseContracts.API.ExperimentItems: HTTP.Interface {}

extension LangfuseContracts.API.ExperimentItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/experiment-items"
        HTTP.Query.form(LangfuseContracts.API.ExperimentItems.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.ExperimentItems {
    public enum Request {}
}

extension LangfuseContracts.API.ExperimentItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("fromStartTime")
        public var fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fields: String?
        public var limit: Int64?
        @Named("scoreLimit")
        public var scoreLimit: Int64?
        public var cursor: String?
        @Named("toStartTime")
        public var toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("experimentId")
        public var experimentId: String?
        @Named("experimentName")
        public var experimentName: String?
        @Named("experimentItemId")
        public var experimentItemId: String?
        @Named("datasetId")
        public var datasetId: String?
        public var filter: String?

        public init(
            fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fields: String? = nil,
            limit: Int64? = nil,
            scoreLimit: Int64? = nil,
            cursor: String? = nil,
            toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            experimentId: String? = nil,
            experimentName: String? = nil,
            experimentItemId: String? = nil,
            datasetId: String? = nil,
            filter: String? = nil
        ) {
            self.fromStartTime = fromStartTime
            self.fields = fields
            self.limit = limit
            self.scoreLimit = scoreLimit
            self.cursor = cursor
            self.toStartTime = toStartTime
            self.experimentId = experimentId
            self.experimentName = experimentName
            self.experimentItemId = experimentItemId
            self.datasetId = datasetId
            self.filter = filter
        }
    }
}
