public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogExportResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("orgId")
        public var orgId: String
        public var type: Langfuse.AuditLogExportResponse.TypeValue
        @Named("bucketName")
        public var bucketName: String
        public var region: String
        @Named("authType")
        public var authType: Langfuse.AuditLogExportResponse.AuthType
        public var prefix: String
        @Named("exportFrequency")
        public var exportFrequency: Langfuse.AuditLogExportResponse.ExportFrequency
        public var enabled: Bool
        @Named("forcePathStyle")
        public var forcePathStyle: Bool
        @Named("fileType")
        public var fileType: Langfuse.AuditLogExportResponse.FileType
        @Named("exportMode")
        public var exportMode: Langfuse.AuditLogExportResponse.ExportMode
        public var compressed: Bool
        @Named("exportFieldGroups")
        public var exportFieldGroups: [Langfuse.AuditLogExportResponse.ExportFieldGroups]
        @Named("syncStatus")
        public var syncStatus: Langfuse.AuditLogExportResponse.SyncStatus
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
            orgId: String,
            type: Langfuse.AuditLogExportResponse.TypeValue,
            bucketName: String,
            region: String,
            authType: Langfuse.AuditLogExportResponse.AuthType,
            prefix: String,
            exportFrequency: Langfuse.AuditLogExportResponse.ExportFrequency,
            enabled: Bool,
            forcePathStyle: Bool,
            fileType: Langfuse.AuditLogExportResponse.FileType,
            exportMode: Langfuse.AuditLogExportResponse.ExportMode,
            compressed: Bool,
            exportFieldGroups: [Langfuse.AuditLogExportResponse.ExportFieldGroups],
            syncStatus: Langfuse.AuditLogExportResponse.SyncStatus,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endpoint: String? = nil,
            accessKeyId: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            crossAccountRoleArn: String? = nil,
            exportStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: String? = nil,
            lastErrorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.orgId = orgId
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
            self.exportFieldGroups = exportFieldGroups
            self.syncStatus = syncStatus
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.endpoint = endpoint
            self.accessKeyId = accessKeyId
            self.roleArn = roleArn
            self.externalId = externalId
            self.crossAccountRoleArn = crossAccountRoleArn
            self.exportStartDate = exportStartDate
            self.nextSyncAt = nextSyncAt
            self.lastSyncAt = lastSyncAt
            self.lastError = lastError
            self.lastErrorAt = lastErrorAt
        }
    }
}

extension Langfuse.AuditLogExportResponse.TypeValue {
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

extension Langfuse.AuditLogExportResponse.AuthType {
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

extension Langfuse.AuditLogExportResponse.ExportFrequency {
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

extension Langfuse.AuditLogExportResponse.FileType {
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

extension Langfuse.AuditLogExportResponse.ExportMode {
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

extension Langfuse.AuditLogExportResponse.ExportFieldGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audit_snapshots": .auditSnapshots
            case "audit_query_details": .auditQueryDetails
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auditSnapshots: "audit_snapshots"
        case .auditQueryDetails: "audit_query_details"
        case .other(let value): value
        }
    }
}

extension Langfuse.AuditLogExportResponse.SyncStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "idle": .idle
            case "running": .running
            case "queued": .queued
            case "up_to_date": .upToDate
            case "disabled": .disabled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .idle: "idle"
        case .running: "running"
        case .queued: "queued"
        case .upToDate: "up_to_date"
        case .disabled: "disabled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case s3Compatible
        case azureBlobStorage
        case googleCloudStorage
        case other(String)
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessKeys
        case roleArn
        case other(String)
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum ExportFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case every20Minutes
        case hourly
        case daily
        case weekly
        case other(String)
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case jsonl
        case parquet
        case other(String)
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum ExportMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullHistory
        case fromToday
        case fromCustomDate
        case other(String)
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum ExportFieldGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auditSnapshots
        case auditQueryDetails
        case other(String)
    }
}

extension Langfuse.AuditLogExportResponse {
    public enum SyncStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idle
        case running
        case queued
        case upToDate
        case disabled
        case error
        case other(String)
    }
}
