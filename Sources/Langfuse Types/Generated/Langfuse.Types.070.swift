public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("projectId")
        public var projectId: String
        @Named("createdBy")
        public var createdBy: String
        public var name: String
        public var description: String
        public var frontmatter: JSON
        public var version: Int64
        public var tags: [String]
        public var labels: [String]
        public var files: [Langfuse.SkillFile]
        @Named("commitMessage")
        public var commitMessage: String?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectId: String,
            createdBy: String,
            name: String,
            description: String,
            frontmatter: JSON,
            version: Int64,
            tags: [String],
            labels: [String],
            files: [Langfuse.SkillFile],
            commitMessage: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.projectId = projectId
            self.createdBy = createdBy
            self.name = name
            self.description = description
            self.frontmatter = frontmatter
            self.version = version
            self.tags = tags
            self.labels = labels
            self.files = files
            self.commitMessage = commitMessage
        }
    }
}
