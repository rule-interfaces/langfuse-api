public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("projectId")
        public var projectId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("objectType")
        public var objectType: Langfuse.Comment.ObjectType
        @Named("objectId")
        public var objectId: String
        public var content: String
        @Named("authorUserId")
        public var authorUserId: String?

        public init(
            id: String,
            projectId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            objectType: Langfuse.Comment.ObjectType,
            objectId: String,
            content: String,
            authorUserId: String? = nil
        ) {
            self.id = id
            self.projectId = projectId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.objectType = objectType
            self.objectId = objectId
            self.content = content
            self.authorUserId = authorUserId
        }
    }
}

extension Langfuse.Comment.ObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRACE": .trace
            case "OBSERVATION": .observation
            case "SESSION": .session
            case "PROMPT": .prompt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "TRACE"
        case .observation: "OBSERVATION"
        case .session: "SESSION"
        case .prompt: "PROMPT"
        case .other(let value): value
        }
    }
}

extension Langfuse.Comment {
    public enum ObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case observation
        case session
        case prompt
        case other(String)
    }
}
