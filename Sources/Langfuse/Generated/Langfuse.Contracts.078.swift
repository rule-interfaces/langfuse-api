public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Integrations {
    public struct BlobStorage: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Integrations {
    public var blobStorage: Langfuse.Path.Integrations.BlobStorage { .init(contract: contract) }
}

extension Langfuse.Path.Integrations.BlobStorage {
    public func list() async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationsResponse { try await self.contract.integrations.blobStorage.list() }

    public func upsert(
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
    ) async throws(Langfuse.Failure) -> Langfuse.BlobStorageIntegrationResponse {
        try await self.contract.integrations.blobStorage.upsert(
            LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert(
                projectId: projectId,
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
                exportSource: exportSource,
                exportFieldGroups: exportFieldGroups
            )
        )
    }
}
