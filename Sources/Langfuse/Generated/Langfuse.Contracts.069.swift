public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Organizations {
    public struct AuditLogExport: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Organizations {
    public var auditLogExport: Langfuse.Path.Organizations.AuditLogExport { .init(contract: contract) }
}

extension Langfuse.Path.Organizations.AuditLogExport {
    public func get() async throws(Langfuse.Failure) -> Langfuse.AuditLogExportResponse { try await self.contract.organizations.auditLogExport.get() }

    public func upsert(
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
    ) async throws(Langfuse.Failure) -> Langfuse.AuditLogExportResponse {
        try await self.contract.organizations.auditLogExport.upsert(
            LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert(
                type: type,
                bucketName: bucketName,
                region: region,
                exportFrequency: exportFrequency,
                enabled: enabled,
                forcePathStyle: forcePathStyle,
                fileType: fileType,
                exportMode: exportMode,
                endpoint: endpoint,
                authType: authType,
                roleArn: roleArn,
                accessKeyId: accessKeyId,
                secretAccessKey: secretAccessKey,
                prefix: prefix,
                exportStartDate: exportStartDate,
                compressed: compressed,
                exportFieldGroups: exportFieldGroups
            )
        )
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationDeletionResponse { try await self.contract.organizations.auditLogExport.delete() }
}
