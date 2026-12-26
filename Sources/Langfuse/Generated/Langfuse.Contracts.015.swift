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

extension LangfuseContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.V2.Datasets.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedDatasets
            func create(_ request: LangfuseContracts.API.V2.Datasets.Request.Create) async throws(Langfuse.Failure) -> Langfuse.Dataset
            func get(datasetName: String) async throws(Langfuse.Failure) -> Langfuse.Dataset
        }
    }
}

extension LangfuseContracts.API.V2.Datasets: HTTP.Interface {}

extension LangfuseContracts.API.V2.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/datasets"
        HTTP.Query.form(LangfuseContracts.API.V2.Datasets.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V2.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/v2/datasets"
        HTTP.Body.json(LangfuseContracts.API.V2.Datasets.Request.Create.self)
    }
}

extension LangfuseContracts.API.V2.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/datasets"
        \.datasetName
    }
}

extension LangfuseContracts.API.V2.Datasets {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.V2.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var metadata: JSON?
        @Named("inputSchema")
        public var inputSchema: JSON?
        @Named("expectedOutputSchema")
        public var expectedOutputSchema: JSON?

        public init(name: String, description: String? = nil, metadata: JSON? = nil, inputSchema: JSON? = nil, expectedOutputSchema: JSON? = nil) {
            self.name = name
            self.description = description
            self.metadata = metadata
            self.inputSchema = inputSchema
            self.expectedOutputSchema = expectedOutputSchema
        }
    }
}
