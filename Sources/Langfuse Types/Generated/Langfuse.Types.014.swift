import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipDeletionResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        @Named("userId")
        public var userId: String

        public init(message: String, userId: String) {
            self.message = message
            self.userId = userId
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProjectsResponse: Hashable, Sendable, JSON.Coded {
        public var projects: [Langfuse.OrganizationProject]

        public init(projects: [Langfuse.OrganizationProject]) {
            self.projects = projects
        }
    }
}
