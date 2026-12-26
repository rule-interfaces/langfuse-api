public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStorageIntegrationStatusResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("projectId")
        public var projectId: String
        @Named("syncStatus")
        public var syncStatus: Langfuse.BlobStorageIntegrationStatusResponse.SyncStatus
        public var enabled: Bool
        @Named("lastSyncAt")
        public var lastSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("nextSyncAt")
        public var nextSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastError")
        public var lastError: String?
        @Named("lastErrorAt")
        public var lastErrorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            projectId: String,
            syncStatus: Langfuse.BlobStorageIntegrationStatusResponse.SyncStatus,
            enabled: Bool,
            lastSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextSyncAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: String? = nil,
            lastErrorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.projectId = projectId
            self.syncStatus = syncStatus
            self.enabled = enabled
            self.lastSyncAt = lastSyncAt
            self.nextSyncAt = nextSyncAt
            self.lastError = lastError
            self.lastErrorAt = lastErrorAt
        }
    }
}

extension Langfuse.BlobStorageIntegrationStatusResponse.SyncStatus {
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

extension Langfuse.BlobStorageIntegrationStatusResponse {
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
