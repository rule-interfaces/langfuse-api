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
    public struct ScoreConfigs: ScoreConfigs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.ScoreConfigs.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.ScoreConfigs
            func create(_ request: LangfuseContracts.API.ScoreConfigs.Request.Create) async throws(Langfuse.Failure) -> Langfuse.ScoreConfig
            func get(configId: String) async throws(Langfuse.Failure) -> Langfuse.ScoreConfig
            func update(configId: String, _ request: LangfuseContracts.API.ScoreConfigs.Request.Update) async throws(Langfuse.Failure) -> Langfuse.ScoreConfig
        }
    }
}

extension LangfuseContracts.API.ScoreConfigs: HTTP.Interface {}

extension LangfuseContracts.API.ScoreConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/score-configs"
        HTTP.Query.form(LangfuseContracts.API.ScoreConfigs.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.ScoreConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/score-configs"
        HTTP.Body.json(LangfuseContracts.API.ScoreConfigs.Request.Create.self)
    }
}

extension LangfuseContracts.API.ScoreConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/score-configs"
        \.configId
    }
}

extension LangfuseContracts.API.ScoreConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/score-configs"
        \.configId
        HTTP.Body.json(LangfuseContracts.API.ScoreConfigs.Request.Update.self)
    }
}

extension LangfuseContracts.API.ScoreConfigs {
    public enum Request {}
}

extension LangfuseContracts.API.ScoreConfigs.Request {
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

extension LangfuseContracts.API.ScoreConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("dataType")
        public var dataType: LangfuseContracts.API.ScoreConfigs.Request.Create.DataType
        public var categories: [Langfuse.ConfigCategory]?
        @Named("minValue")
        public var minValue: Double?
        @Named("maxValue")
        public var maxValue: Double?
        public var description: String?

        public init(
            name: String,
            dataType: LangfuseContracts.API.ScoreConfigs.Request.Create.DataType,
            categories: [Langfuse.ConfigCategory]? = nil,
            minValue: Double? = nil,
            maxValue: Double? = nil,
            description: String? = nil
        ) {
            self.name = name
            self.dataType = dataType
            self.categories = categories
            self.minValue = minValue
            self.maxValue = maxValue
            self.description = description
        }
    }
}

extension LangfuseContracts.API.ScoreConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("isArchived")
        public var isArchived: Bool?
        public var name: String?
        public var categories: [Langfuse.ConfigCategory]?
        @Named("minValue")
        public var minValue: Double?
        @Named("maxValue")
        public var maxValue: Double?
        public var description: String?

        public init(isArchived: Bool? = nil, name: String? = nil, categories: [Langfuse.ConfigCategory]? = nil, minValue: Double? = nil, maxValue: Double? = nil, description: String? = nil) {
            self.isArchived = isArchived
            self.name = name
            self.categories = categories
            self.minValue = minValue
            self.maxValue = maxValue
            self.description = description
        }
    }
}

extension LangfuseContracts.API.ScoreConfigs.Request.Create.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NUMERIC": .numeric
            case "BOOLEAN": .boolean
            case "CATEGORICAL": .categorical
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .numeric: "NUMERIC"
        case .boolean: "BOOLEAN"
        case .categorical: "CATEGORICAL"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.ScoreConfigs.Request.Create {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numeric
        case boolean
        case categorical
        case text
        case other(String)
    }
}
