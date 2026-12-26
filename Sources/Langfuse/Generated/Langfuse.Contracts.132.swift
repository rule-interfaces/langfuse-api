public import Langfuse_Types

extension Langfuse.Path.Unstable {
    public struct TopicMaps: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable {
    public var topicMaps: Langfuse.Path.Unstable.TopicMaps { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.TopicMaps {
    public func list(
        kind: LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery.Kind? = nil,
        name: String? = nil,
        enabled: Bool? = nil,
        status: String? = nil,
        filter: String? = nil,
        page: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapList {
        try await self.contract.unstable.topicMaps.list(
            LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery(kind: kind, name: name, enabled: enabled, status: status, filter: filter, page: page, limit: limit)
        )
    }

    public func create(_ request: Langfuse.UnstableCreateTopicMapRequest) async throws(Langfuse.Failure) -> Langfuse.UnstableTopicMapDetail {
        try await self.contract.unstable.topicMaps.create(request)
    }
}
