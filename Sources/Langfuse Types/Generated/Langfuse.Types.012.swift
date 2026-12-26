public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOrganizationModelResponse: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsResponse: Hashable, Sendable, JSON.Coded {
        public var memberships: [Langfuse.MembershipResponse]

        public init(memberships: [Langfuse.MembershipResponse]) {
            self.memberships = memberships
        }
    }
}
