import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetItemMediaReferenceMedia: Hashable, Sendable, JSON.Coded {
        @Named("mediaId")
        public var mediaId: String
        @Named("contentType")
        public var contentType: String
        @Named("contentLength")
        public var contentLength: Int64
        public var url: String
        @Named("urlExpiry")
        public var urlExpiry: String

        public init(mediaId: String, contentType: String, contentLength: Int64, url: String, urlExpiry: String) {
            self.mediaId = mediaId
            self.contentType = contentType
            self.contentLength = contentLength
            self.url = url
            self.urlExpiry = urlExpiry
        }
    }
}
