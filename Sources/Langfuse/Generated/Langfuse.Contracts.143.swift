public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicFacet: Sendable {
        package let contract: LangfuseContracts.API
        package let facetId: String
    }
}

extension Langfuse.Path.Unstable {
    public func topicFacet(_ facetId: String) -> Langfuse.Path.Unstable.TopicFacet { .init(contract: contract, facetId: facetId) }
}

extension Langfuse.Path.Unstable.TopicFacet {
    public func get() async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetDetail { try await self.contract.unstable.topicFacets.get(facetId: self.facetId) }

    public func update(
        ifRevision: String,
        prompt: String? = nil,
        outputDefinition: Langfuse.UnstableTopicFacetOutputDefinitionInput? = nil,
        outputConfig: Langfuse.UnstableTopicFacetOutputConfigInput? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicFacetDetail {
        try await self.contract.unstable.topicFacets.update(
            facetId: self.facetId,
            LangfuseContracts.API.Unstable.TopicFacets.Request.Update(ifRevision: ifRevision, prompt: prompt, outputDefinition: outputDefinition, outputConfig: outputConfig)
        )
    }
}
