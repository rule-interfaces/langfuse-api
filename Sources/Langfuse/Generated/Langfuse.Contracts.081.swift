public import Coder
public import IETF_RFC_3339
public import JSON
public import Langfuse_Types

extension Langfuse.Path {
    public struct DatasetItems: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var datasetItems: Langfuse.Path.DatasetItems { .init(contract: contract) }
}

extension Langfuse.Path.DatasetItems {
    public func list(
        datasetName: String? = nil,
        sourceTraceId: String? = nil,
        sourceObservationId: String? = nil,
        version: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        page: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.PaginatedDatasetItems {
        try await self.contract.datasetItems.list(
            LangfuseContracts.API.DatasetItems.Request.ListQuery(
                datasetName: datasetName,
                sourceTraceId: sourceTraceId,
                sourceObservationId: sourceObservationId,
                version: version,
                page: page,
                limit: limit
            )
        )
    }

    public func create(
        datasetName: String,
        input: JSON? = nil,
        expectedOutput: JSON? = nil,
        metadata: JSON? = nil,
        sourceTraceId: String? = nil,
        sourceObservationId: String? = nil,
        id: String? = nil,
        status: LangfuseContracts.API.DatasetItems.Request.Create.Status? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.DatasetItem {
        try await self.contract.datasetItems.create(
            LangfuseContracts.API.DatasetItems.Request.Create(
                datasetName: datasetName,
                input: input,
                expectedOutput: expectedOutput,
                metadata: metadata,
                sourceTraceId: sourceTraceId,
                sourceObservationId: sourceObservationId,
                id: id,
                status: status
            )
        )
    }
}
