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

extension LangfuseContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogExport: AuditLogExport.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Langfuse.Failure) -> Langfuse.AuditLogExportResponse
            func upsert(_ request: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert) async throws(Langfuse.Failure) -> Langfuse.AuditLogExportResponse
            func delete() async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationDeletionResponse
        }
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport: HTTP.Interface {}

extension LangfuseContracts.API.Organizations.AuditLogExport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/organizations/audit-log-export"
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/public/organizations/audit-log-export"
        HTTP.Body.json(LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.self)
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/organizations/audit-log-export"
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport {
    public enum Request {}
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var type: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.TypeValue
        @Named("bucketName")
        public var bucketName: String
        public var region: String
        @Named("exportFrequency")
        public var exportFrequency: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFrequency
        public var enabled: Bool
        @Named("forcePathStyle")
        public var forcePathStyle: Bool
        @Named("fileType")
        public var fileType: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.FileType
        @Named("exportMode")
        public var exportMode: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportMode
        public var endpoint: String?
        @Named("authType")
        public var authType: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.AuthType?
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
        @Named("exportFieldGroups")
        public var exportFieldGroups: [LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFieldGroups]?

        public init(
            type: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.TypeValue,
            bucketName: String,
            region: String,
            exportFrequency: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFrequency,
            enabled: Bool,
            forcePathStyle: Bool,
            fileType: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.FileType,
            exportMode: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportMode,
            endpoint: String? = nil,
            authType: LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.AuthType? = nil,
            roleArn: String? = nil,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            prefix: String? = nil,
            exportStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            compressed: Bool? = nil,
            exportFieldGroups: [LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFieldGroups]? = nil
        ) {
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
            self.exportFieldGroups = exportFieldGroups
        }
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.TypeValue {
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

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.AuthType {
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

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFrequency {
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

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.FileType {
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

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportMode {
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

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFieldGroups {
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

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case s3Compatible
        case azureBlobStorage
        case googleCloudStorage
        case other(String)
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessKeys
        case roleArn
        case other(String)
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert {
    public enum ExportFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case every20Minutes
        case hourly
        case daily
        case weekly
        case other(String)
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case jsonl
        case parquet
        case other(String)
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert {
    public enum ExportMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullHistory
        case fromToday
        case fromCustomDate
        case other(String)
    }
}

extension LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert {
    public enum ExportFieldGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auditSnapshots
        case auditQueryDetails
        case other(String)
    }
}
