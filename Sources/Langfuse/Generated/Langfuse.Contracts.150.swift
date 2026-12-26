public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path {
    public struct MediaStep: Sendable {
        package let contract: LangfuseContracts.API
        package let mediaId: String
    }
}

extension Langfuse.Path {
    public func media(_ mediaId: String) -> Langfuse.Path.MediaStep { .init(contract: contract, mediaId: mediaId) }
}

extension Langfuse.Path.MediaStep {
    public func get() async throws(Langfuse.Failure) -> Langfuse.GetMediaResponse { try await self.contract.media.get(mediaId: self.mediaId) }

    public func update(uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uploadHttpStatus: Int64, uploadHttpError: String? = nil, uploadTimeMs: Int64? = nil) async throws(Langfuse.Failure) {
        try await self.contract.media.update(
            mediaId: self.mediaId,
            LangfuseContracts.API.Media.Request.Update(uploadedAt: uploadedAt, uploadHttpStatus: uploadHttpStatus, uploadHttpError: uploadHttpError, uploadTimeMs: uploadTimeMs)
        )
    }
}
