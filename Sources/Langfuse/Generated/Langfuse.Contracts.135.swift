public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct Topics: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var topics: Langfuse.Path.Unstable.Topics { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.Topics {
    public func list(
        fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        mapId: String? = nil,
        mapName: String? = nil,
        mapKind: LangfuseContracts.API.Unstable.Topics.Request.ListQuery.MapKind? = nil,
        facetId: String? = nil,
        facetName: String? = nil,
        filter: String? = nil,
        orderBy: LangfuseContracts.API.Unstable.Topics.Request.ListQuery.OrderBy? = nil,
        page: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicList {
        try await self.contract.unstable.topics.list(
            LangfuseContracts.API.Unstable.Topics.Request.ListQuery(
                fromTimestamp: fromTimestamp,
                toTimestamp: toTimestamp,
                mapId: mapId,
                mapName: mapName,
                mapKind: mapKind,
                facetId: facetId,
                facetName: facetName,
                filter: filter,
                orderBy: orderBy,
                page: page,
                limit: limit
            )
        )
    }
}
