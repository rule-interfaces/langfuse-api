public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path {
    public struct Experiments: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var experiments: Langfuse.Path.Experiments { .init(contract: contract) }
}

extension Langfuse.Path.Experiments {
    public func list(
        fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: String? = nil,
        limit: Int64? = nil,
        scoreLimit: Int64? = nil,
        cursor: String? = nil,
        toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        name: String? = nil,
        datasetId: String? = nil,
        filter: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ExperimentsResponse {
        try await self.contract.experiments.list(
            LangfuseContracts.API.Experiments.Request.ListQuery(
                fromStartTime: fromStartTime,
                fields: fields,
                limit: limit,
                scoreLimit: scoreLimit,
                cursor: cursor,
                toStartTime: toStartTime,
                id: id,
                name: name,
                datasetId: datasetId,
                filter: filter
            )
        )
    }
}
