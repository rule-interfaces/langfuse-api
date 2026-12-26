public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicMap: Sendable {
        package let contract: LangfuseContracts.API
        package let mapId: String
    }
}

extension Langfuse.Path.Unstable {
    public func topicMap(_ mapId: String) -> Langfuse.Path.Unstable.TopicMap { .init(contract: contract, mapId: mapId) }
}

extension Langfuse.Path.Unstable.TopicMap {
    public func get(refreshRequestId: String? = nil) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapDetail {
        try await self.contract.unstable.topicMaps.get(mapId: self.mapId, LangfuseContracts.API.Unstable.TopicMaps.Request.GetQuery(refreshRequestId: refreshRequestId))
    }

    public func update(
        ifRevision: String,
        name: String? = nil,
        filter: [Langfuse.EvaluationRuleFilter]? = nil,
        sampling: Double? = nil,
        enabled: Bool? = nil,
        facetIds: [String]? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapDetail {
        try await self.contract.unstable.topicMaps.update(
            mapId: self.mapId,
            LangfuseContracts.API.Unstable.TopicMaps.Request.Update(ifRevision: ifRevision, name: name, filter: filter, sampling: sampling, enabled: enabled, facetIds: facetIds)
        )
    }

    public func delete(ifRevision: String, confirm: Bool) async throws(Langfuse.Failure) -> Langfuse.UnstableDeleteTopicMapResponse {
        try await self.contract.unstable.topicMaps.delete(mapId: self.mapId, LangfuseContracts.API.Unstable.TopicMaps.Request.Delete(ifRevision: ifRevision, confirm: confirm))
    }

    public func refresh(requestId: String) async throws(Langfuse.Failure) -> Langfuse.UnstableRefreshTopicMapResponse {
        try await self.contract.unstable.topicMaps.refresh(mapId: self.mapId, LangfuseContracts.API.Unstable.TopicMaps.Request.Refresh(requestId: requestId))
    }
}
