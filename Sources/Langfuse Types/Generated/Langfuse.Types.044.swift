public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("modelName")
        public var modelName: String
        @Named("matchPattern")
        public var matchPattern: String
        @Named("tokenizerConfig")
        public var tokenizerConfig: JSON
        public var scope: Langfuse.Model.Scope
        @Named("isLangfuseManaged")
        public var isLangfuseManaged: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var prices: [String: Langfuse.ModelPrice]
        @Named("pricingTiers")
        public var pricingTiers: [Langfuse.PricingTier]
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var unit: Langfuse.Model.Unit?
        @Named("inputPrice")
        public var inputPrice: Double?
        @Named("outputPrice")
        public var outputPrice: Double?
        @Named("totalPrice")
        public var totalPrice: Double?
        @Named("tokenizerId")
        public var tokenizerId: String?

        public init(
            id: String,
            modelName: String,
            matchPattern: String,
            tokenizerConfig: JSON,
            scope: Langfuse.Model.Scope,
            isLangfuseManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            prices: [String: Langfuse.ModelPrice],
            pricingTiers: [Langfuse.PricingTier],
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            unit: Langfuse.Model.Unit? = nil,
            inputPrice: Double? = nil,
            outputPrice: Double? = nil,
            totalPrice: Double? = nil,
            tokenizerId: String? = nil
        ) {
            self.id = id
            self.modelName = modelName
            self.matchPattern = matchPattern
            self.tokenizerConfig = tokenizerConfig
            self.scope = scope
            self.isLangfuseManaged = isLangfuseManaged
            self.createdAt = createdAt
            self.prices = prices
            self.pricingTiers = pricingTiers
            self.startDate = startDate
            self.unit = unit
            self.inputPrice = inputPrice
            self.outputPrice = outputPrice
            self.totalPrice = totalPrice
            self.tokenizerId = tokenizerId
        }
    }
}

extension Langfuse.Model.Unit {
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

extension Langfuse.Model.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT": .project
            case "ORGANIZATION": .organization
            case "LANGFUSE": .langfuse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "PROJECT"
        case .organization: "ORGANIZATION"
        case .langfuse: "LANGFUSE"
        case .other(let value): value
        }
    }
}

extension Langfuse.Model {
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

extension Langfuse.Model {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case organization
        case langfuse
        case other(String)
    }
}
