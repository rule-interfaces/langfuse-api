public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicMapDetail: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var revision: String
        @Named("automaticProcessing")
        public var automaticProcessing: Bool
        public var refresh: Langfuse.UnstableTopicMapRefresh
        public var id: String
        public var kind: Langfuse.UnstableTopicMapDetail.Kind
        public var name: String
        public var filter: [Langfuse.EvaluationRuleReadFilter]
        @Named("facetIds")
        public var facetIds: [String]
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var facets: [Langfuse.UnstableTopicMapFacet]
        public var enabled: Bool?
        public var status: String?
        public var sampling: Double?
        public var window: Langfuse.UnstableTopicWindow?
        @Named("lastRefitAt")
        public var lastRefitAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            url: String,
            revision: String,
            automaticProcessing: Bool,
            refresh: Langfuse.UnstableTopicMapRefresh,
            id: String,
            kind: Langfuse.UnstableTopicMapDetail.Kind,
            name: String,
            filter: [Langfuse.EvaluationRuleReadFilter],
            facetIds: [String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            facets: [Langfuse.UnstableTopicMapFacet],
            enabled: Bool? = nil,
            status: String? = nil,
            sampling: Double? = nil,
            window: Langfuse.UnstableTopicWindow? = nil,
            lastRefitAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.url = url
            self.revision = revision
            self.automaticProcessing = automaticProcessing
            self.refresh = refresh
            self.id = id
            self.kind = kind
            self.name = name
            self.filter = filter
            self.facetIds = facetIds
            self.updatedAt = updatedAt
            self.facets = facets
            self.enabled = enabled
            self.status = status
            self.sampling = sampling
            self.window = window
            self.lastRefitAt = lastRefitAt
            self.createdAt = createdAt
        }
    }
}

extension Langfuse.UnstableTopicMapDetail.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "snapshot": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .snapshot: "snapshot"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicMapDetail {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case snapshot
        case other(String)
    }
}
