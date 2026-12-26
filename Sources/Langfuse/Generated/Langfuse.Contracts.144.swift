public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct Topic: Sendable {
        package let contract: LangfuseContracts.API
        package let topicStableId: String
    }
}

extension Langfuse.Path.Unstable {
    public func topic(_ topicStableId: String) -> Langfuse.Path.Unstable.Topic { .init(contract: contract, topicStableId: topicStableId) }
}

extension Langfuse.Path.Unstable.Topic {
    public func get(
        fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        mapId: String? = nil,
        mapName: String? = nil,
        mapKind: LangfuseContracts.API.Unstable.Topics.Request.GetQuery.MapKind? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicWithStatus {
        try await self.contract.unstable.topics.get(
            topicStableId: self.topicStableId,
            LangfuseContracts.API.Unstable.Topics.Request.GetQuery(fromTimestamp: fromTimestamp, toTimestamp: toTimestamp, mapId: mapId, mapName: mapName, mapKind: mapKind)
        )
    }
}
