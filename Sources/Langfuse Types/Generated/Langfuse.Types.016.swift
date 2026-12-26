public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStorageIntegrationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("projectId")
        public var projectId: String
        public var type: Langfuse.BlobStorageIntegrationResponse.TypeValue
        @Named("bucketName")
        public var bucketName: String
        public var region: String
        @Named("authType")
        public var authType: Langfuse.BlobStorageIntegrationResponse.AuthType
        public var prefix: String
        @Named("exportFrequency")
        public var exportFrequency: Langfuse.BlobStorageIntegrationResponse.ExportFrequency
        public var enabled: Bool
        @Named("forcePathStyle")
        public var forcePathStyle: Bool
        @Named("fileType")
        public var fileType: Langfuse.BlobStorageIntegrationResponse.FileType
        @Named("exportMode")
        public var exportMode: Langfuse.BlobStorageIntegrationResponse.ExportMode
        public var compressed: Bool
        @Named("exportSource")
        public var exportSource: Langfuse.BlobStorageIntegrationResponse.ExportSource
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endpoint: String?
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        @Named("crossAccountRoleArn")
        public var crossAccountRoleArn: String?
        @Named("exportStartDate")
        public var exportStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("exportFieldGroups")
        public var exportFieldGroups: [Langfuse.BlobStorageIntegrationResponse.ExportFieldGroups]?
        @Named("nextSyncAt")
        public var nextSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastSyncAt")
        public var lastSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastError")
        public var lastError: String?
        @Named("lastErrorAt")
        public var lastErrorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            projectId: String,
            type: Langfuse.BlobStorageIntegrationResponse.TypeValue,
            bucketName: String,
            region: String,
            authType: Langfuse.BlobStorageIntegrationResponse.AuthType,
            prefix: String,
            exportFrequency: Langfuse.BlobStorageIntegrationResponse.ExportFrequency,
            enabled: Bool,
            forcePathStyle: Bool,
            fileType: Langfuse.BlobStorageIntegrationResponse.FileType,
            exportMode: Langfuse.BlobStorageIntegrationResponse.ExportMode,
            compressed: Bool,
            exportSource: Langfuse.BlobStorageIntegrationResponse.ExportSource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endpoint: String? = nil,
            accessKeyId: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            crossAccountRoleArn: String? = nil,
            exportStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exportFieldGroups: [Langfuse.BlobStorageIntegrationResponse.ExportFieldGroups]? = nil,
            nextSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: String? = nil,
            lastErrorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.projectId = projectId
            self.type = type
            self.bucketName = bucketName
            self.region = region
            self.authType = authType
            self.prefix = prefix
            self.exportFrequency = exportFrequency
            self.enabled = enabled
            self.forcePathStyle = forcePathStyle
            self.fileType = fileType
            self.exportMode = exportMode
            self.compressed = compressed
            self.exportSource = exportSource
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.endpoint = endpoint
            self.accessKeyId = accessKeyId
            self.roleArn = roleArn
            self.externalId = externalId
            self.crossAccountRoleArn = crossAccountRoleArn
            self.exportStartDate = exportStartDate
            self.exportFieldGroups = exportFieldGroups
            self.nextSyncAt = nextSyncAt
            self.lastSyncAt = lastSyncAt
            self.lastError = lastError
            self.lastErrorAt = lastErrorAt
        }
    }
}

extension Langfuse.BlobStorageIntegrationResponse.TypeValue {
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

extension Langfuse.BlobStorageIntegrationResponse.AuthType {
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

extension Langfuse.BlobStorageIntegrationResponse.ExportFrequency {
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

extension Langfuse.BlobStorageIntegrationResponse.FileType {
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

extension Langfuse.BlobStorageIntegrationResponse.ExportMode {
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

extension Langfuse.BlobStorageIntegrationResponse.ExportSource {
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

extension Langfuse.BlobStorageIntegrationResponse.ExportFieldGroups {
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

extension Langfuse.BlobStorageIntegrationResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case s3Compatible
        case azureBlobStorage
        case googleCloudStorage
        case other(String)
    }
}

extension Langfuse.BlobStorageIntegrationResponse {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessKeys
        case roleArn
        case other(String)
    }
}

extension Langfuse.BlobStorageIntegrationResponse {
    public enum ExportFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case every20Minutes
        case hourly
        case daily
        case weekly
        case other(String)
    }
}

extension Langfuse.BlobStorageIntegrationResponse {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case jsonl
        case parquet
        case other(String)
    }
}

extension Langfuse.BlobStorageIntegrationResponse {
    public enum ExportMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullHistory
        case fromToday
        case fromCustomDate
        case other(String)
    }
}

extension Langfuse.BlobStorageIntegrationResponse {
    public enum ExportSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacyTracesObservations
        case observationsV2
        case legacyTracesAndEnrichedObservations
        case other(String)
    }
}

extension Langfuse.BlobStorageIntegrationResponse {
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
