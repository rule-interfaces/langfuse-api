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
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Models.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.PaginatedModels
            func create(_ request: LangfuseContracts.API.Models.Request.Create) async throws(Langfuse.Failure) -> Langfuse.Model
            func get(id: String) async throws(Langfuse.Failure) -> Langfuse.Model
            func upsert(id: String, _ request: LangfuseContracts.API.Models.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.Model
            func delete(id: String) async throws(Langfuse.Failure)
        }
    }
}

extension LangfuseContracts.API.Models: HTTP.Interface {}

extension LangfuseContracts.API.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/models"
        HTTP.Query.form(LangfuseContracts.API.Models.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Models.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/models"
        HTTP.Body.json(LangfuseContracts.API.Models.Request.Create.self)
    }
}

extension LangfuseContracts.API.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/models"
        \.id
    }
}

extension LangfuseContracts.API.Models.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/models"
        \.id
        HTTP.Body.json(LangfuseContracts.API.Models.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Models.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/models"
        \.id
    }
}

extension LangfuseContracts.API.Models {
    public enum Request {}
}

extension LangfuseContracts.API.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?
        public var scope: LangfuseContracts.API.Models.Request.ListQuery.Scope?

        public init(page: Int64? = nil, limit: Int64? = nil, scope: LangfuseContracts.API.Models.Request.ListQuery.Scope? = nil) {
            self.page = page
            self.limit = limit
            self.scope = scope
        }
    }
}

extension LangfuseContracts.API.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("modelName")
        public var modelName: String
        @Named("matchPattern")
        public var matchPattern: String
        public var unit: LangfuseContracts.API.Models.Request.Create.Unit
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("inputPrice")
        public var inputPrice: Double?
        @Named("outputPrice")
        public var outputPrice: Double?
        @Named("totalPrice")
        public var totalPrice: Double?
        @Named("pricingTiers")
        public var pricingTiers: [Langfuse.PricingTierInput]?
        @Named("tokenizerId")
        public var tokenizerId: LangfuseContracts.API.Models.Request.Create.TokenizerId?
        @Named("tokenizerConfig")
        public var tokenizerConfig: JSON?

        public init(
            modelName: String,
            matchPattern: String,
            unit: LangfuseContracts.API.Models.Request.Create.Unit,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inputPrice: Double? = nil,
            outputPrice: Double? = nil,
            totalPrice: Double? = nil,
            pricingTiers: [Langfuse.PricingTierInput]? = nil,
            tokenizerId: LangfuseContracts.API.Models.Request.Create.TokenizerId? = nil,
            tokenizerConfig: JSON? = nil
        ) {
            self.modelName = modelName
            self.matchPattern = matchPattern
            self.unit = unit
            self.startDate = startDate
            self.inputPrice = inputPrice
            self.outputPrice = outputPrice
            self.totalPrice = totalPrice
            self.pricingTiers = pricingTiers
            self.tokenizerId = tokenizerId
            self.tokenizerConfig = tokenizerConfig
        }
    }
}

extension LangfuseContracts.API.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("modelName")
        public var modelName: String
        @Named("matchPattern")
        public var matchPattern: String
        public var unit: LangfuseContracts.API.Models.Request.Upsert.Unit
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("inputPrice")
        public var inputPrice: Double?
        @Named("outputPrice")
        public var outputPrice: Double?
        @Named("totalPrice")
        public var totalPrice: Double?
        @Named("pricingTiers")
        public var pricingTiers: [Langfuse.PricingTierInput]?
        @Named("tokenizerId")
        public var tokenizerId: LangfuseContracts.API.Models.Request.Upsert.TokenizerId?
        @Named("tokenizerConfig")
        public var tokenizerConfig: JSON?

        public init(
            modelName: String,
            matchPattern: String,
            unit: LangfuseContracts.API.Models.Request.Upsert.Unit,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inputPrice: Double? = nil,
            outputPrice: Double? = nil,
            totalPrice: Double? = nil,
            pricingTiers: [Langfuse.PricingTierInput]? = nil,
            tokenizerId: LangfuseContracts.API.Models.Request.Upsert.TokenizerId? = nil,
            tokenizerConfig: JSON? = nil
        ) {
            self.modelName = modelName
            self.matchPattern = matchPattern
            self.unit = unit
            self.startDate = startDate
            self.inputPrice = inputPrice
            self.outputPrice = outputPrice
            self.totalPrice = totalPrice
            self.pricingTiers = pricingTiers
            self.tokenizerId = tokenizerId
            self.tokenizerConfig = tokenizerConfig
        }
    }
}

extension LangfuseContracts.API.Models.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Models.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case project = "PROJECT"
        case organization = "ORGANIZATION"
        case langfuse = "LANGFUSE"
    }
}

extension LangfuseContracts.API.Models.Request.Create.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARACTERS": .characters
            case "TOKENS": .tokens
            case "MILLISECONDS": .milliseconds
            case "SECONDS": .seconds
            case "IMAGES": .images
            case "REQUESTS": .requests
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .characters: "CHARACTERS"
        case .tokens: "TOKENS"
        case .milliseconds: "MILLISECONDS"
        case .seconds: "SECONDS"
        case .images: "IMAGES"
        case .requests: "REQUESTS"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Models.Request.Create.TokenizerId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai": .openai
            case "claude": .claude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openai: "openai"
        case .claude: "claude"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Models.Request.Create {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case characters
        case tokens
        case milliseconds
        case seconds
        case images
        case requests
        case other(String)
    }
}

extension LangfuseContracts.API.Models.Request.Create {
    public enum TokenizerId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case claude
        case other(String)
    }
}

extension LangfuseContracts.API.Models.Request.Upsert.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARACTERS": .characters
            case "TOKENS": .tokens
            case "MILLISECONDS": .milliseconds
            case "SECONDS": .seconds
            case "IMAGES": .images
            case "REQUESTS": .requests
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .characters: "CHARACTERS"
        case .tokens: "TOKENS"
        case .milliseconds: "MILLISECONDS"
        case .seconds: "SECONDS"
        case .images: "IMAGES"
        case .requests: "REQUESTS"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Models.Request.Upsert.TokenizerId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai": .openai
            case "claude": .claude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openai: "openai"
        case .claude: "claude"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Models.Request.Upsert {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case characters
        case tokens
        case milliseconds
        case seconds
        case images
        case requests
        case other(String)
    }
}

extension LangfuseContracts.API.Models.Request.Upsert {
    public enum TokenizerId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case claude
        case other(String)
    }
}
