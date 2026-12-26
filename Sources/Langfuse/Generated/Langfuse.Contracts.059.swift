import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicMapPreviews: TopicMapPreviews.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangfuseContracts.API.Unstable.TopicMapPreviews.Request.Create) async throws(Langfuse.Failure) -> Langfuse.UnstablePreviewTopicMapResponse
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicMapPreviews: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.TopicMapPreviews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/topic-map-previews"
        HTTP.Body.json(LangfuseContracts.API.Unstable.TopicMapPreviews.Request.Create.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicMapPreviews {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.TopicMapPreviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var window: Langfuse.UnstableTopicWindow
        public var filter: [Langfuse.EvaluationRuleFilter]
        public var sampling: Double?
        @Named("sampleLimit")
        public var sampleLimit: Int64?
        public var facets: [Langfuse.UnstableTopicFacetVersion]?

        public init(
            window: Langfuse.UnstableTopicWindow,
            filter: [Langfuse.EvaluationRuleFilter],
            sampling: Double? = nil,
            sampleLimit: Int64? = nil,
            facets: [Langfuse.UnstableTopicFacetVersion]? = nil
        ) {
            self.window = window
            self.filter = filter
            self.sampling = sampling
            self.sampleLimit = sampleLimit
            self.facets = facets
        }
    }
}
