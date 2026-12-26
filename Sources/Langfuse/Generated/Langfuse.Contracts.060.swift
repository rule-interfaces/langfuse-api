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

extension LangfuseContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicFacets: TopicFacets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.Unstable.TopicFacets.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetList
            func create(_ request: LangfuseContracts.API.Unstable.TopicFacets.Request.Create) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetDetail
            func get(facetId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetDetail
            func update(facetId: String, _ request: LangfuseContracts.API.Unstable.TopicFacets.Request.Update) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetDetail
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.TopicFacets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topic-facets"
        HTTP.Query.form(LangfuseContracts.API.Unstable.TopicFacets.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/unstable/topic-facets"
        HTTP.Body.json(LangfuseContracts.API.Unstable.TopicFacets.Request.Create.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/topic-facets"
        \.facetId
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/unstable/topic-facets"
        \.facetId
        HTTP.Body.json(LangfuseContracts.API.Unstable.TopicFacets.Request.Update.self)
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.TopicFacets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var active: Bool?
        public var filter: String?
        public var page: Int64?
        public var limit: Int64?

        public init(name: String? = nil, active: Bool? = nil, filter: String? = nil, page: Int64? = nil, limit: Int64? = nil) {
            self.name = name
            self.active = active
            self.filter = filter
            self.page = page
            self.limit = limit
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("requestId")
        public var requestId: String
        public var name: String
        public var prompt: String
        public var description: String?
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.UnstableTopicFacetOutputDefinitionInput?
        @Named("outputConfig")
        public var outputConfig: Langfuse.UnstableTopicFacetOutputConfigInput?

        public init(
            requestId: String,
            name: String,
            prompt: String,
            description: String? = nil,
            outputDefinition: Langfuse.UnstableTopicFacetOutputDefinitionInput? = nil,
            outputConfig: Langfuse.UnstableTopicFacetOutputConfigInput? = nil
        ) {
            self.requestId = requestId
            self.name = name
            self.prompt = prompt
            self.description = description
            self.outputDefinition = outputDefinition
            self.outputConfig = outputConfig
        }
    }
}

extension LangfuseContracts.API.Unstable.TopicFacets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ifRevision")
        public var ifRevision: String
        public var prompt: String?
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.UnstableTopicFacetOutputDefinitionInput?
        @Named("outputConfig")
        public var outputConfig: Langfuse.UnstableTopicFacetOutputConfigInput?

        public init(
            ifRevision: String,
            prompt: String? = nil,
            outputDefinition: Langfuse.UnstableTopicFacetOutputDefinitionInput? = nil,
            outputConfig: Langfuse.UnstableTopicFacetOutputConfigInput? = nil
        ) {
            self.ifRevision = ifRevision
            self.prompt = prompt
            self.outputDefinition = outputDefinition
            self.outputConfig = outputConfig
        }
    }
}
