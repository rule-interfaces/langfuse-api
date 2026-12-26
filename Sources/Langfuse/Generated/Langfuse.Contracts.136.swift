public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicSummaries: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var topicSummaries: Langfuse.Path.Unstable.TopicSummaries { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.TopicSummaries {
    public func list(
        fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        mapId: String? = nil,
        mapName: String? = nil,
        mapKind: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.MapKind? = nil,
        facetId: String? = nil,
        facetName: String? = nil,
        topicStableId: String? = nil,
        topicName: String? = nil,
        traceId: String? = nil,
        state: String? = nil,
        assignmentStatus: String? = nil,
        filter: String? = nil,
        truncateSummaries: Bool? = nil,
        orderBy: LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.OrderBy? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicSummaryList {
        try await self.contract.unstable.topicSummaries.list(
            LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery(
                fromTimestamp: fromTimestamp,
                toTimestamp: toTimestamp,
                mapId: mapId,
                mapName: mapName,
                mapKind: mapKind,
                facetId: facetId,
                facetName: facetName,
                topicStableId: topicStableId,
                topicName: topicName,
                traceId: traceId,
                state: state,
                assignmentStatus: assignmentStatus,
                filter: filter,
                truncateSummaries: truncateSummaries,
                orderBy: orderBy,
                limit: limit,
                cursor: cursor
            )
        )
    }
}
