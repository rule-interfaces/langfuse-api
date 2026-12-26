public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicAssignments: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var topicAssignments: Langfuse.Path.Unstable.TopicAssignments { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.TopicAssignments {
    public func list(
        fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        mapId: String? = nil,
        mapName: String? = nil,
        mapKind: LangfuseContracts.API.Unstable.TopicAssignments.Request.ListQuery.MapKind? = nil,
        facetId: String? = nil,
        facetName: String? = nil,
        topicStableId: String? = nil,
        topicName: String? = nil,
        traceId: String? = nil,
        status: String? = nil,
        filter: String? = nil,
        orderBy: LangfuseContracts.API.Unstable.TopicAssignments.Request.ListQuery.OrderBy? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicAssignmentList {
        try await self.contract.unstable.topicAssignments.list(
            LangfuseContracts.API.Unstable.TopicAssignments.Request.ListQuery(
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
                status: status,
                filter: filter,
                orderBy: orderBy,
                limit: limit,
                cursor: cursor
            )
        )
    }
}
