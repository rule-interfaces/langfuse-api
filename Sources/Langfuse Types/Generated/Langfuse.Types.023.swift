public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dataset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: JSON
        @Named("projectId")
        public var projectId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        @Named("inputSchema")
        public var inputSchema: JSON?
        @Named("expectedOutputSchema")
        public var expectedOutputSchema: JSON?

        public init(
            id: String,
            name: String,
            metadata: JSON,
            projectId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            inputSchema: JSON? = nil,
            expectedOutputSchema: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.projectId = projectId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.inputSchema = inputSchema
            self.expectedOutputSchema = expectedOutputSchema
        }
    }
}
