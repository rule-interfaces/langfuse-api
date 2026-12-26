public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var scope: Langfuse.OrganizationModel.Scope
        @Named("modelName")
        public var modelName: String
        @Named("matchPattern")
        public var matchPattern: String
        @Named("pricingTiers")
        public var pricingTiers: [Langfuse.PricingTier]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            scope: Langfuse.OrganizationModel.Scope,
            modelName: String,
            matchPattern: String,
            pricingTiers: [Langfuse.PricingTier],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.scope = scope
            self.modelName = modelName
            self.matchPattern = matchPattern
            self.pricingTiers = pricingTiers
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Langfuse.OrganizationModel.Scope {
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

extension Langfuse.OrganizationModel {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case organization
        case langfuse
        case other(String)
    }
}
