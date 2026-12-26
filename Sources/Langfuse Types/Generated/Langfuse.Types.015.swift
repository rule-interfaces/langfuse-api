import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeysResponse: Hashable, Sendable, JSON.Coded {
        @Named("apiKeys")
        public var apiKeys: [Langfuse.OrganizationApiKey]

        public init(apiKeys: [Langfuse.OrganizationApiKey]) {
            self.apiKeys = apiKeys
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStorageIntegrationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.BlobStorageIntegrationResponse]

        public init(data: [Langfuse.BlobStorageIntegrationResponse]) {
            self.data = data
        }
    }
}
