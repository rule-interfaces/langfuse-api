public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path {
    public struct ExperimentItems: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var experimentItems: Langfuse.Path.ExperimentItems { .init(contract: contract) }
}

extension Langfuse.Path.ExperimentItems {
    public func list(
        fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: String? = nil,
        limit: Int64? = nil,
        scoreLimit: Int64? = nil,
        cursor: String? = nil,
        toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        experimentId: String? = nil,
        experimentName: String? = nil,
        experimentItemId: String? = nil,
        datasetId: String? = nil,
        filter: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ExperimentItemsResponse {
        try await self.contract.experimentItems.list(
            LangfuseContracts.API.ExperimentItems.Request.ListQuery(
                fromStartTime: fromStartTime,
                fields: fields,
                limit: limit,
                scoreLimit: scoreLimit,
                cursor: cursor,
                toStartTime: toStartTime,
                experimentId: experimentId,
                experimentName: experimentName,
                experimentItemId: experimentItemId,
                datasetId: datasetId,
                filter: filter
            )
        )
    }
}
