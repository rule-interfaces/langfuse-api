import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillFile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var path: String
        @Named("blobId")
        public var blobId: String
        @Named("sha256Hash")
        public var sha256Hash: String
        @Named("contentType")
        public var contentType: String
        @Named("contentLength")
        public var contentLength: Int64
        public var content: String?

        public init(id: String, path: String, blobId: String, sha256Hash: String, contentType: String, contentLength: Int64, content: String? = nil) {
            self.id = id
            self.path = path
            self.blobId = blobId
            self.sha256Hash = sha256Hash
            self.contentType = contentType
            self.contentLength = contentLength
            self.content = content
        }
    }
}
