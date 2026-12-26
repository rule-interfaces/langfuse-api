import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaUploadUrlResponse: Hashable, Sendable, JSON.Coded {
        @Named("mediaId")
        public var mediaId: String
        @Named("uploadUrl")
        public var uploadUrl: String?

        public init(mediaId: String, uploadUrl: String? = nil) {
            self.mediaId = mediaId
            self.uploadUrl = uploadUrl
        }
    }
}
