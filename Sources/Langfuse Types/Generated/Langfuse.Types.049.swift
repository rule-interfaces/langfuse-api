import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var organization: Langfuse.Organization
        public var metadata: JSON
        @Named("retentionDays")
        public var retentionDays: Int64?

        public init(id: String, name: String, organization: Langfuse.Organization, metadata: JSON, retentionDays: Int64? = nil) {
            self.id = id
            self.name = name
            self.organization = organization
            self.metadata = metadata
            self.retentionDays = retentionDays
        }
    }
}
