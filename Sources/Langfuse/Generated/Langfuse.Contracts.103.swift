public import Langfuse_Types

extension Langfuse.Path {
    public struct Media: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var media: Langfuse.Path.Media { .init(contract: contract) }
}

extension Langfuse.Path.Media {
    public func create(
        contentType: LangfuseContracts.API.Media.Request.Create.ContentType,
        contentLength: Int64,
        sha256Hash: String,
        field: String,
        traceId: String? = nil,
        observationId: String? = nil,
        datasetId: String? = nil,
        datasetItemId: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.GetMediaUploadUrlResponse {
        try await self.contract.media.create(
            LangfuseContracts.API.Media.Request.Create(
                contentType: contentType,
                contentLength: contentLength,
                sha256Hash: sha256Hash,
                field: field,
                traceId: traceId,
                observationId: observationId,
                datasetId: datasetId,
                datasetItemId: datasetItemId
            )
        )
    }
}
