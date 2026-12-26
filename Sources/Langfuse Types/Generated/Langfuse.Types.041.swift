public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaResponse: Hashable, Sendable, JSON.Coded {
        @Named("mediaId")
        public var mediaId: String
        @Named("contentType")
        public var contentType: String
        @Named("contentLength")
        public var contentLength: Int64
        @Named("uploadedAt")
        public var uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        @Named("urlExpiry")
        public var urlExpiry: String

        public init(mediaId: String, contentType: String, contentLength: Int64, uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, url: String, urlExpiry: String) {
            self.mediaId = mediaId
            self.contentType = contentType
            self.contentLength = contentLength
            self.uploadedAt = uploadedAt
            self.url = url
            self.urlExpiry = urlExpiry
        }
    }
}
