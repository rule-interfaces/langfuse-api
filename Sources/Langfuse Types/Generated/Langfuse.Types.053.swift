import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceProviderConfig: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        @Named("documentationUri")
        public var documentationUri: String
        public var patch: Langfuse.ScimFeatureSupport
        public var bulk: Langfuse.BulkConfig
        public var filter: Langfuse.FilterConfig
        @Named("changePassword")
        public var changePassword: Langfuse.ScimFeatureSupport
        public var sort: Langfuse.ScimFeatureSupport
        public var etag: Langfuse.ScimFeatureSupport
        @Named("authenticationSchemes")
        public var authenticationSchemes: [Langfuse.AuthenticationScheme]
        public var meta: Langfuse.ResourceMeta

        public init(
            schemas: [String],
            documentationUri: String,
            patch: Langfuse.ScimFeatureSupport,
            bulk: Langfuse.BulkConfig,
            filter: Langfuse.FilterConfig,
            changePassword: Langfuse.ScimFeatureSupport,
            sort: Langfuse.ScimFeatureSupport,
            etag: Langfuse.ScimFeatureSupport,
            authenticationSchemes: [Langfuse.AuthenticationScheme],
            meta: Langfuse.ResourceMeta
        ) {
            self.schemas = schemas
            self.documentationUri = documentationUri
            self.patch = patch
            self.bulk = bulk
            self.filter = filter
            self.changePassword = changePassword
            self.sort = sort
            self.etag = etag
            self.authenticationSchemes = authenticationSchemes
            self.meta = meta
        }
    }
}
