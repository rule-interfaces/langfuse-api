public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            func get(mediaId: String) async throws(Langfuse.Failure) -> Langfuse.GetMediaResponse
            func update(mediaId: String, _ request: LangfuseContracts.API.Media.Request.Update) async throws(Langfuse.Failure)
            func create(_ request: LangfuseContracts.API.Media.Request.Create) async throws(Langfuse.Failure) -> Langfuse.GetMediaUploadUrlResponse
        }
    }
}

extension LangfuseContracts.API.Media: HTTP.Interface {}

extension LangfuseContracts.API.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/media"
        \.mediaId
    }
}

extension LangfuseContracts.API.Media.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/media"
        \.mediaId
        HTTP.Body.json(LangfuseContracts.API.Media.Request.Update.self)
    }
}

extension LangfuseContracts.API.Media.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/media"
        HTTP.Body.json(LangfuseContracts.API.Media.Request.Create.self)
    }
}

extension LangfuseContracts.API.Media {
    public enum Request {}
}

extension LangfuseContracts.API.Media.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("uploadedAt")
        public var uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("uploadHttpStatus")
        public var uploadHttpStatus: Int64
        @Named("uploadHttpError")
        public var uploadHttpError: String?
        @Named("uploadTimeMs")
        public var uploadTimeMs: Int64?

        public init(uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uploadHttpStatus: Int64, uploadHttpError: String? = nil, uploadTimeMs: Int64? = nil) {
            self.uploadedAt = uploadedAt
            self.uploadHttpStatus = uploadHttpStatus
            self.uploadHttpError = uploadHttpError
            self.uploadTimeMs = uploadTimeMs
        }
    }
}

extension LangfuseContracts.API.Media.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: LangfuseContracts.API.Media.Request.Create.ContentType
        @Named("contentLength")
        public var contentLength: Int64
        @Named("sha256Hash")
        public var sha256Hash: String
        public var field: String
        @Named("traceId")
        public var traceId: String?
        @Named("observationId")
        public var observationId: String?
        @Named("datasetId")
        public var datasetId: String?
        @Named("datasetItemId")
        public var datasetItemId: String?

        public init(
            contentType: LangfuseContracts.API.Media.Request.Create.ContentType,
            contentLength: Int64,
            sha256Hash: String,
            field: String,
            traceId: String? = nil,
            observationId: String? = nil,
            datasetId: String? = nil,
            datasetItemId: String? = nil
        ) {
            self.contentType = contentType
            self.contentLength = contentLength
            self.sha256Hash = sha256Hash
            self.field = field
            self.traceId = traceId
            self.observationId = observationId
            self.datasetId = datasetId
            self.datasetItemId = datasetItemId
        }
    }
}

extension LangfuseContracts.API.Media.Request.Create.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/png": .imagePng
            case "image/jpeg": .imageJpeg
            case "image/jpg": .imageJpg
            case "image/webp": .imageWebp
            case "image/gif": .imageGif
            case "image/svg+xml": .imageSvgXml
            case "image/tiff": .imageTiff
            case "image/bmp": .imageBmp
            case "image/avif": .imageAvif
            case "image/heic": .imageHeic
            case "audio/mpeg": .audioMpeg
            case "audio/mp3": .audioMp3
            case "audio/wav": .audioWav
            case "audio/ogg": .audioOgg
            case "audio/oga": .audioOga
            case "audio/aac": .audioAac
            case "audio/mp4": .audioMp4
            case "audio/flac": .audioFlac
            case "audio/opus": .audioOpus
            case "audio/webm": .audioWebm
            case "video/mp4": .videoMp4
            case "video/webm": .videoWebm
            case "video/ogg": .videoOgg
            case "video/mpeg": .videoMpeg
            case "video/quicktime": .videoQuicktime
            case "video/x-msvideo": .videoXMsvideo
            case "video/x-matroska": .videoXMatroska
            case "text/plain": .textPlain
            case "text/html": .textHtml
            case "text/css": .textCss
            case "text/csv": .textCsv
            case "text/markdown": .textMarkdown
            case "text/x-python": .textXPython
            case "application/javascript": .applicationJavascript
            case "text/x-typescript": .textXTypescript
            case "application/x-yaml": .applicationXYaml
            case "application/pdf": .applicationPdf
            case "application/msword": .applicationMsword
            case "application/vnd.ms-excel": .applicationVndMsExcel
            case "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet": .applicationVndOpenxmlformatsOfficedocumentSpreadsheetmlSheet
            case "application/zip": .applicationZip
            case "application/json": .applicationJson
            case "application/xml": .applicationXml
            case "application/octet-stream": .applicationOctetStream
            case "application/vnd.openxmlformats-officedocument.wordprocessingml.document": .applicationVndOpenxmlformatsOfficedocumentWordprocessingmlDocument
            case "application/vnd.openxmlformats-officedocument.presentationml.presentation": .applicationVndOpenxmlformatsOfficedocumentPresentationmlPresentation
            case "application/rtf": .applicationRtf
            case "application/x-ndjson": .applicationXNdjson
            case "application/vnd.apache.parquet": .applicationVndApacheParquet
            case "application/gzip": .applicationGzip
            case "application/x-tar": .applicationXTar
            case "application/x-7z-compressed": .applicationX7ZCompressed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imagePng: "image/png"
        case .imageJpeg: "image/jpeg"
        case .imageJpg: "image/jpg"
        case .imageWebp: "image/webp"
        case .imageGif: "image/gif"
        case .imageSvgXml: "image/svg+xml"
        case .imageTiff: "image/tiff"
        case .imageBmp: "image/bmp"
        case .imageAvif: "image/avif"
        case .imageHeic: "image/heic"
        case .audioMpeg: "audio/mpeg"
        case .audioMp3: "audio/mp3"
        case .audioWav: "audio/wav"
        case .audioOgg: "audio/ogg"
        case .audioOga: "audio/oga"
        case .audioAac: "audio/aac"
        case .audioMp4: "audio/mp4"
        case .audioFlac: "audio/flac"
        case .audioOpus: "audio/opus"
        case .audioWebm: "audio/webm"
        case .videoMp4: "video/mp4"
        case .videoWebm: "video/webm"
        case .videoOgg: "video/ogg"
        case .videoMpeg: "video/mpeg"
        case .videoQuicktime: "video/quicktime"
        case .videoXMsvideo: "video/x-msvideo"
        case .videoXMatroska: "video/x-matroska"
        case .textPlain: "text/plain"
        case .textHtml: "text/html"
        case .textCss: "text/css"
        case .textCsv: "text/csv"
        case .textMarkdown: "text/markdown"
        case .textXPython: "text/x-python"
        case .applicationJavascript: "application/javascript"
        case .textXTypescript: "text/x-typescript"
        case .applicationXYaml: "application/x-yaml"
        case .applicationPdf: "application/pdf"
        case .applicationMsword: "application/msword"
        case .applicationVndMsExcel: "application/vnd.ms-excel"
        case .applicationVndOpenxmlformatsOfficedocumentSpreadsheetmlSheet: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        case .applicationZip: "application/zip"
        case .applicationJson: "application/json"
        case .applicationXml: "application/xml"
        case .applicationOctetStream: "application/octet-stream"
        case .applicationVndOpenxmlformatsOfficedocumentWordprocessingmlDocument: "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
        case .applicationVndOpenxmlformatsOfficedocumentPresentationmlPresentation: "application/vnd.openxmlformats-officedocument.presentationml.presentation"
        case .applicationRtf: "application/rtf"
        case .applicationXNdjson: "application/x-ndjson"
        case .applicationVndApacheParquet: "application/vnd.apache.parquet"
        case .applicationGzip: "application/gzip"
        case .applicationXTar: "application/x-tar"
        case .applicationX7ZCompressed: "application/x-7z-compressed"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Media.Request.Create {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imagePng
        case imageJpeg
        case imageJpg
        case imageWebp
        case imageGif
        case imageSvgXml
        case imageTiff
        case imageBmp
        case imageAvif
        case imageHeic
        case audioMpeg
        case audioMp3
        case audioWav
        case audioOgg
        case audioOga
        case audioAac
        case audioMp4
        case audioFlac
        case audioOpus
        case audioWebm
        case videoMp4
        case videoWebm
        case videoOgg
        case videoMpeg
        case videoQuicktime
        case videoXMsvideo
        case videoXMatroska
        case textPlain
        case textHtml
        case textCss
        case textCsv
        case textMarkdown
        case textXPython
        case applicationJavascript
        case textXTypescript
        case applicationXYaml
        case applicationPdf
        case applicationMsword
        case applicationVndMsExcel
        case applicationVndOpenxmlformatsOfficedocumentSpreadsheetmlSheet
        case applicationZip
        case applicationJson
        case applicationXml
        case applicationOctetStream
        case applicationVndOpenxmlformatsOfficedocumentWordprocessingmlDocument
        case applicationVndOpenxmlformatsOfficedocumentPresentationmlPresentation
        case applicationRtf
        case applicationXNdjson
        case applicationVndApacheParquet
        case applicationGzip
        case applicationXTar
        case applicationX7ZCompressed
        case other(String)
    }
}
