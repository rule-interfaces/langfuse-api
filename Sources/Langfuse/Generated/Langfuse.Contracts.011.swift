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

extension LangfuseContracts.API.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BlobStorage: BlobStorage.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationsResponse
            func upsert(_ request: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationResponse
            func get(id: String) async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationStatusResponse
            func delete(id: String) async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationDeletionResponse
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage: HTTP.Interface {}

extension LangfuseContracts.API.Integrations.BlobStorage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/integrations/blob-storage"
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/integrations/blob-storage"
        HTTP.Body.json(LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/integrations/blob-storage"
        \.id
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/integrations/blob-storage"
        \.id
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage {
    public enum Request {}
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var type: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.TypeValue
        @Named("bucketName")
        public var bucketName: String
        public var region: String
        @Named("exportFrequency")
        public var exportFrequency: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFrequency
        public var enabled: Bool
        @Named("forcePathStyle")
        public var forcePathStyle: Bool
        @Named("fileType")
        public var fileType: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.FileType
        @Named("exportMode")
        public var exportMode: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportMode
        public var endpoint: String?
        @Named("authType")
        public var authType: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.AuthType?
        @Named("roleArn")
        public var roleArn: String?
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        public var prefix: String?
        @Named("exportStartDate")
        public var exportStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var compressed: Bool?
        @Named("exportSource")
        public var exportSource: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportSource?
        @Named("exportFieldGroups")
        public var exportFieldGroups: [LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFieldGroups]?

        public init(
            projectId: String,
            type: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.TypeValue,
            bucketName: String,
            region: String,
            exportFrequency: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFrequency,
            enabled: Bool,
            forcePathStyle: Bool,
            fileType: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.FileType,
            exportMode: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportMode,
            endpoint: String? = nil,
            authType: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.AuthType? = nil,
            roleArn: String? = nil,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            prefix: String? = nil,
            exportStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            compressed: Bool? = nil,
            exportSource: LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportSource? = nil,
            exportFieldGroups: [LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFieldGroups]? = nil
        ) {
            self.projectId = projectId
            self.type = type
            self.bucketName = bucketName
            self.region = region
            self.exportFrequency = exportFrequency
            self.enabled = enabled
            self.forcePathStyle = forcePathStyle
            self.fileType = fileType
            self.exportMode = exportMode
            self.endpoint = endpoint
            self.authType = authType
            self.roleArn = roleArn
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.prefix = prefix
            self.exportStartDate = exportStartDate
            self.compressed = compressed
            self.exportSource = exportSource
            self.exportFieldGroups = exportFieldGroups
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S3": .s3
            case "S3_COMPATIBLE": .s3Compatible
            case "AZURE_BLOB_STORAGE": .azureBlobStorage
            case "GOOGLE_CLOUD_STORAGE": .googleCloudStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "S3"
        case .s3Compatible: "S3_COMPATIBLE"
        case .azureBlobStorage: "AZURE_BLOB_STORAGE"
        case .googleCloudStorage: "GOOGLE_CLOUD_STORAGE"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_KEYS": .accessKeys
            case "ROLE_ARN": .roleArn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessKeys: "ACCESS_KEYS"
        case .roleArn: "ROLE_ARN"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "every_20_minutes": .every20Minutes
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .every20Minutes: "every_20_minutes"
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.FileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON": .json
            case "CSV": .csv
            case "JSONL": .jsonl
            case "PARQUET": .parquet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "JSON"
        case .csv: "CSV"
        case .jsonl: "JSONL"
        case .parquet: "PARQUET"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_HISTORY": .fullHistory
            case "FROM_TODAY": .fromToday
            case "FROM_CUSTOM_DATE": .fromCustomDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullHistory: "FULL_HISTORY"
        case .fromToday: "FROM_TODAY"
        case .fromCustomDate: "FROM_CUSTOM_DATE"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEGACY_TRACES_OBSERVATIONS": .legacyTracesObservations
            case "OBSERVATIONS_V2": .observationsV2
            case "LEGACY_TRACES_AND_ENRICHED_OBSERVATIONS": .legacyTracesAndEnrichedObservations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .legacyTracesObservations: "LEGACY_TRACES_OBSERVATIONS"
        case .observationsV2: "OBSERVATIONS_V2"
        case .legacyTracesAndEnrichedObservations: "LEGACY_TRACES_AND_ENRICHED_OBSERVATIONS"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFieldGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "core": .core
            case "basic": .basic
            case "time": .time
            case "io": .io
            case "metadata": .metadata
            case "model": .model
            case "usage": .usage
            case "prompt": .prompt
            case "metrics": .metrics
            case "tools": .tools
            case "trace_context": .traceContext
            case "score_metadata": .scoreMetadata
            case "score_provenance": .scoreProvenance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .core: "core"
        case .basic: "basic"
        case .time: "time"
        case .io: "io"
        case .metadata: "metadata"
        case .model: "model"
        case .usage: "usage"
        case .prompt: "prompt"
        case .metrics: "metrics"
        case .tools: "tools"
        case .traceContext: "trace_context"
        case .scoreMetadata: "score_metadata"
        case .scoreProvenance: "score_provenance"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case s3Compatible
        case azureBlobStorage
        case googleCloudStorage
        case other(String)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessKeys
        case roleArn
        case other(String)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum ExportFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case every20Minutes
        case hourly
        case daily
        case weekly
        case other(String)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case jsonl
        case parquet
        case other(String)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum ExportMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullHistory
        case fromToday
        case fromCustomDate
        case other(String)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum ExportSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacyTracesObservations
        case observationsV2
        case legacyTracesAndEnrichedObservations
        case other(String)
    }
}

extension LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert {
    public enum ExportFieldGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case core
        case basic
        case time
        case io
        case metadata
        case model
        case usage
        case prompt
        case metrics
        case tools
        case traceContext
        case scoreMetadata
        case scoreProvenance
        case other(String)
    }
}
