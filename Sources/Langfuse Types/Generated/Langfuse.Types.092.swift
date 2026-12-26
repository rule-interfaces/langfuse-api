import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum UnstableCreateTopicMapRequest: Hashable, Sendable, JSON.Coded {
        indirect case unstableCreateLiveTopicMapRequest(Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest)
        indirect case unstableCreateSnapshotTopicMapRequest(Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest)
        case other(JSON)
    }
}

extension Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest.Kind {
    public var description: String { rawValue }
}

extension Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case live
    }
}

extension Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest.Kind {
    public var description: String { rawValue }
}

extension Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snapshot
    }
}

extension Langfuse.UnstableCreateTopicMapRequest {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("live") {
                    return .unstableCreateLiveTopicMapRequest(try Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("snapshot") {
                    return .unstableCreateSnapshotTopicMapRequest(try Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unstableCreateLiveTopicMapRequest(let value): try Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest.coder.json(value)
                case .unstableCreateSnapshotTopicMapRequest(let value): try Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.UnstableCreateTopicMapRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableCreateLiveTopicMapRequest: Hashable, Sendable, JSON.Coded {
        public let kind: Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest.Kind
        @Named("requestId")
        public var requestId: String
        public var name: String
        public var filter: [Langfuse.EvaluationRuleFilter]
        public var sampling: Double
        public var enabled: Bool
        @Named("facetIds")
        public var facetIds: [String]

        public init(requestId: String, name: String, filter: [Langfuse.EvaluationRuleFilter], sampling: Double, enabled: Bool, facetIds: [String]) {
            self.requestId = requestId
            self.name = name
            self.filter = filter
            self.sampling = sampling
            self.enabled = enabled
            self.facetIds = facetIds
            self.kind = .live
        }

        private init(
            kind: Langfuse.UnstableCreateTopicMapRequest.UnstableCreateLiveTopicMapRequest.Kind,
            requestId: String,
            name: String,
            filter: [Langfuse.EvaluationRuleFilter],
            sampling: Double,
            enabled: Bool,
            facetIds: [String]
        ) {
            self.kind = kind
            self.requestId = requestId
            self.name = name
            self.filter = filter
            self.sampling = sampling
            self.enabled = enabled
            self.facetIds = facetIds
        }
    }
}

extension Langfuse.UnstableCreateTopicMapRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableCreateSnapshotTopicMapRequest: Hashable, Sendable, JSON.Coded {
        public let kind: Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest.Kind
        @Named("requestId")
        public var requestId: String
        public var name: String
        public var filter: [Langfuse.EvaluationRuleFilter]
        public var window: Langfuse.UnstableTopicWindow
        public var facets: [Langfuse.UnstableTopicFacetVersion]
        public var summarize: Langfuse.UnstableTopicSnapshotSummarize?

        public init(
            requestId: String,
            name: String,
            filter: [Langfuse.EvaluationRuleFilter],
            window: Langfuse.UnstableTopicWindow,
            facets: [Langfuse.UnstableTopicFacetVersion],
            summarize: Langfuse.UnstableTopicSnapshotSummarize? = nil
        ) {
            self.requestId = requestId
            self.name = name
            self.filter = filter
            self.window = window
            self.facets = facets
            self.summarize = summarize
            self.kind = .snapshot
        }

        private init(
            kind: Langfuse.UnstableCreateTopicMapRequest.UnstableCreateSnapshotTopicMapRequest.Kind,
            requestId: String,
            name: String,
            filter: [Langfuse.EvaluationRuleFilter],
            window: Langfuse.UnstableTopicWindow,
            facets: [Langfuse.UnstableTopicFacetVersion],
            summarize: Langfuse.UnstableTopicSnapshotSummarize?
        ) {
            self.kind = kind
            self.requestId = requestId
            self.name = name
            self.filter = filter
            self.window = window
            self.facets = facets
            self.summarize = summarize
        }
    }
}
