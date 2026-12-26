public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicFacets: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var topicFacets: Langfuse.Path.Unstable.TopicFacets { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.TopicFacets {
    public func list(name: String? = nil, active: Bool? = nil, filter: String? = nil, page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetList {
        try await self.contract.unstable.topicFacets.list(LangfuseContracts.API.Unstable.TopicFacets.Request.ListQuery(name: name, active: active, filter: filter, page: page, limit: limit))
    }

    public func create(
        requestId: String,
        name: String,
        prompt: String,
        description: String? = nil,
        outputDefinition: Langfuse.UnstableTopicFacetOutputDefinitionInput? = nil,
        outputConfig: Langfuse.UnstableTopicFacetOutputConfigInput? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetDetail {
        try await self.contract.unstable.topicFacets.create(
            LangfuseContracts.API.Unstable.TopicFacets.Request.Create(
                requestId: requestId,
                name: name,
                prompt: prompt,
                description: description,
                outputDefinition: outputDefinition,
                outputConfig: outputConfig
            )
        )
    }
}
