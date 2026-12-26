public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicMapPreviews: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var topicMapPreviews: Langfuse.Path.Unstable.TopicMapPreviews { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.TopicMapPreviews {
    public func create(
        window: Langfuse.UnstableTopicWindow,
        filter: [Langfuse.EvaluationRuleFilter],
        sampling: Double? = nil,
        sampleLimit: Int64? = nil,
        facets: [Langfuse.UnstableTopicFacetVersion]? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstablePreviewTopicMapResponse {
        try await self.contract.unstable.topicMapPreviews.create(
            LangfuseContracts.API.Unstable.TopicMapPreviews.Request.Create(window: window, filter: filter, sampling: sampling, sampleLimit: sampleLimit, facets: facets)
        )
    }
}
