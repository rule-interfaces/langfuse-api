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
    public struct DatasetItems: DatasetItems.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.DatasetItems.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedDatasetItems
            func create(_ request: LangfuseContracts.API.DatasetItems.Request.Create) async throws(Langfuse.Failure) -> Langfuse.DatasetItem
            func get(id: String) async throws(Langfuse.Failure) -> Langfuse.DatasetItem
            func delete(id: String) async throws(Langfuse.Failure) -> Langfuse.DeleteDatasetItemResponse
        }
    }
}

extension LangfuseContracts.API.DatasetItems: HTTP.Interface {}

extension LangfuseContracts.API.DatasetItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/dataset-items"
        HTTP.Query.form(LangfuseContracts.API.DatasetItems.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.DatasetItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/dataset-items"
        HTTP.Body.json(LangfuseContracts.API.DatasetItems.Request.Create.self)
    }
}

extension LangfuseContracts.API.DatasetItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/dataset-items"
        \.id
    }
}

extension LangfuseContracts.API.DatasetItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/dataset-items"
        \.id
    }
}

extension LangfuseContracts.API.DatasetItems {
    public enum Request {}
}

extension LangfuseContracts.API.DatasetItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetName")
        public var datasetName: String?
        @Named("sourceTraceId")
        public var sourceTraceId: String?
        @Named("sourceObservationId")
        public var sourceObservationId: String?
        public var version: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var page: Int64?
        public var limit: Int64?

        public init(
            datasetName: String? = nil,
            sourceTraceId: String? = nil,
            sourceObservationId: String? = nil,
            version: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            page: Int64? = nil,
            limit: Int64? = nil
        ) {
            self.datasetName = datasetName
            self.sourceTraceId = sourceTraceId
            self.sourceObservationId = sourceObservationId
            self.version = version
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.DatasetItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("datasetName")
        public var datasetName: String
        public var input: JSON?
        @Named("expectedOutput")
        public var expectedOutput: JSON?
        public var metadata: JSON?
        @Named("sourceTraceId")
        public var sourceTraceId: String?
        @Named("sourceObservationId")
        public var sourceObservationId: String?
        public var id: String?
        public var status: LangfuseContracts.API.DatasetItems.Request.Create.Status?

        public init(
            datasetName: String,
            input: JSON? = nil,
            expectedOutput: JSON? = nil,
            metadata: JSON? = nil,
            sourceTraceId: String? = nil,
            sourceObservationId: String? = nil,
            id: String? = nil,
            status: LangfuseContracts.API.DatasetItems.Request.Create.Status? = nil
        ) {
            self.datasetName = datasetName
            self.input = input
            self.expectedOutput = expectedOutput
            self.metadata = metadata
            self.sourceTraceId = sourceTraceId
            self.sourceObservationId = sourceObservationId
            self.id = id
            self.status = status
        }
    }
}

extension LangfuseContracts.API.DatasetItems.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.DatasetItems.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
