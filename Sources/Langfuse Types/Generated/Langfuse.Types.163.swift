public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillMeta: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var tags: [String]
        @Named("latestVersion")
        public var latestVersion: Int64
        @Named("latestVersionCreatedAt")
        public var latestVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("latestVersionLastUpdatedAt")
        public var latestVersionLastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("productionVersion")
        public var productionVersion: Int64?

        public init(
            name: String,
            description: String,
            tags: [String],
            latestVersion: Int64,
            latestVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            latestVersionLastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            productionVersion: Int64? = nil
        ) {
            self.name = name
            self.description = description
            self.tags = tags
            self.latestVersion = latestVersion
            self.latestVersionCreatedAt = latestVersionCreatedAt
            self.latestVersionLastUpdatedAt = latestVersionLastUpdatedAt
            self.productionVersion = productionVersion
        }
    }
}
